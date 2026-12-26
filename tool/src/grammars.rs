use std::collections::BTreeMap;
use std::path::{Path, PathBuf};
use std::process::Command;
use std::sync::Mutex;
use std::sync::atomic::{AtomicUsize, Ordering};

use anyhow::{Context, Result, bail};
use regex::Regex;
use tree_sitter_generate::{
    ALLOC_HEADER, ARRAY_HEADER, OptLevel, PARSER_HEADER, generate_parser_for_grammar, load_grammar_file,
};

use crate::pack::sha256;
use crate::root;
use crate::table::{Source, Table, Upstream};

// What every grammar is built with, besides its own source.
const HOW: &str =
    concat!(include_str!("grammars.rs"), include_str!("../libc/libc.c"), include_str!("../libc/runtime.txt"));

// Builds the grammars of some languages to wasm, and next to each `lua.wasm` a `lua.license` for who
// hands the build on, and a `lua.from` that says what it was built from. One built from the same is left
// as it is.
pub fn build(table: &Table, names: &[String]) -> Result<()> {
    let mut todo = BTreeMap::new();

    for name in names {
        if let Some((owner, source)) = table.source(name) {
            todo.insert(owner, source);
        }
    }

    let todo: Vec<_> = todo.into_iter().collect();
    let (sources, out) = (root().join("sources"), root().join("grammars"));
    let next = AtomicUsize::new(0);
    let failed = Mutex::new(Vec::new());

    std::fs::create_dir_all(&out)?;

    std::thread::scope(|scope| {
        for _ in 0..std::thread::available_parallelism().map_or(1, |n| n.get()) {
            scope.spawn(|| {
                while let Some((owner, source)) = todo.get(next.fetch_add(1, Ordering::Relaxed)) {
                    if let Err(e) = one(source, &table.folder.join(owner), &sources, &out) {
                        failed.lock().unwrap().push(format!("{owner}: {e:#}"));
                    }
                }
            });
        }
    });

    let failed = failed.into_inner().unwrap();

    if !failed.is_empty() {
        bail!("{} of {} failed\n{}", failed.len(), todo.len(), failed.join("\n"));
    }

    Ok(())
}

fn one(grammar: &Source, ours: &Path, sources: &Path, out: &Path) -> Result<()> {
    let name = &grammar.name;
    let wasm = out.join(format!("{name}.wasm"));
    let stamp = out.join(format!("{name}.from"));
    let from = from(grammar, ours)?;

    if wasm.exists() && std::fs::read_to_string(&stamp).is_ok_and(|built| built == from) {
        return Ok(());
    }

    let upstream = grammar.upstream();
    let (at, folder) = match &upstream {
        Some(it) => (format!("{}\n{}", it.git, it.rev), sources.join(format!("{name}-{}", it.rev))),
        None => (env!("CARGO_PKG_REPOSITORY").to_string(), sources.join(name)),
    };
    let inside = folder.join(upstream.as_ref().map_or("", |it| it.path));
    let source = inside.join("src");

    match &upstream {
        Some(it) => fetch(it, &folder, &patches(ours)?)?,
        None => std::fs::create_dir_all(&source)?,
    }

    if ours.join("grammar.js").exists() {
        generate(&source, &extended(&source, ours, upstream.is_some())?)?;
    } else if !source.join("parser.c").exists() {
        generate(&source, &std::fs::read_to_string(source.join("grammar.json"))?)?;
    }

    if ours.join("scanner.c").exists() {
        std::fs::copy(ours.join("scanner.c"), source.join("scanner.c"))?;
    }

    for (header, code) in headers(ours)? {
        std::fs::write(source.join(header), code)?;
    }

    let license = match &upstream {
        Some(_) => license(&[&inside, &folder, ours])?,
        None => license(&[&root()])?,
    };

    std::fs::write(out.join(format!("{name}.license")), format!("{name}\n{at}\n\n{license}"))?;
    compile(name, &folder, &source, &wasm)?;
    std::fs::write(stamp, from)?;

    Ok(())
}

// All that a build comes from, in one number.
fn from(grammar: &Source, ours: &Path) -> Result<String> {
    let mut from = HOW.to_string();

    if let Some(it) = grammar.upstream() {
        from += &format!("{}\n{}\n{}\n", it.git, it.rev, it.path);
    }

    for patch in patches(ours)? {
        from += &std::fs::read_to_string(patch)?;
    }

    for folder in lineage(ours)? {
        for file in ["LICENSE", "grammar.js", "scanner.c", "scanner.h"] {
            from += &std::fs::read_to_string(folder.join(file)).unwrap_or_default();
        }
    }

    Ok(sha256(from.as_bytes()))
}

// A `grammar.js` whose first line is `// inherits: _a,_b` goes after the ones of those folders, as the
// queries do. The folders of one, from the first it comes from to its own.
fn lineage(ours: &Path) -> Result<Vec<PathBuf>> {
    let code = std::fs::read_to_string(ours.join("grammar.js")).unwrap_or_default();
    let names = code.lines().next().and_then(|line| line.strip_prefix("// inherits: "));
    let mut folders = Vec::new();

    for name in names.into_iter().flat_map(|names| names.split(',')) {
        let parent = ours.with_file_name(name.trim());

        if !parent.join("grammar.js").exists() {
            bail!("it inherits from {name}, which has no grammar.js");
        }

        for folder in lineage(&parent)? {
            if !folders.contains(&folder) {
                folders.push(folder);
            }
        }
    }

    folders.push(ours.to_path_buf());

    Ok(folders)
}

fn patches(ours: &Path) -> Result<Vec<PathBuf>> {
    let mut patches = Vec::new();

    for folder in lineage(ours)? {
        patches.extend(files(&folder.join("patches"))?);
    }

    Ok(patches)
}

// The `scanner.h` of each folder a scanner comes from, which it includes by the name of the folder: `_c.h`.
fn headers(ours: &Path) -> Result<Vec<(String, String)>> {
    let mut headers = Vec::new();

    for folder in lineage(ours)? {
        let name = folder.file_name().context("a language has a folder")?.to_string_lossy();
        let header = folder.join("scanner.h");

        if header.exists() {
            headers.push((format!("{name}.h"), std::fs::read_to_string(header)?));
        }
    }

    Ok(headers)
}

fn fetch(upstream: &Upstream, folder: &Path, patches: &[PathBuf]) -> Result<()> {
    if !folder.join(".git/FETCH_HEAD").exists() {
        std::fs::create_dir_all(folder)?;
        git(folder, &["init", "-q"])?;
        git(folder, &["fetch", "-q", "--depth", "1", upstream.git, upstream.rev])?;
    }

    git(folder, &["checkout", "-qf", "FETCH_HEAD"])?;
    git(folder, &["clean", "-qfd"])?;

    for patch in patches {
        git(folder, &["apply", patch.to_str().context("a path is text")?])?;
    }

    Ok(())
}

// A `grammar.js` of ours says what is different in the grammar of the repository, which it has as
// `upstream`: `grammar(upstream, { ... })`. It comes from `grammar.json`, which is data, so no code of
// theirs runs: https://tree-sitter.github.io/tree-sitter/creating-parsers/3-writing-the-grammar.html
fn extended(source: &Path, ours: &Path, has_upstream: bool) -> Result<String> {
    let file = source.join("ombu.js");
    let mut upstream = String::new();
    let mut code = String::new();

    if has_upstream {
        let theirs = std::fs::read_to_string(source.join("grammar.json"))?;

        upstream = format!("const upstream = {{ grammar: {{ precedences: [], reserved: {{}}, ...{theirs} }} }};");
    }

    for folder in lineage(ours)? {
        code += &std::fs::read_to_string(folder.join("grammar.js"))?;
    }

    // tree-sitter 0.27 reads `a{2,}` as `a{2}`
    if let Some(it) = Regex::new(r"[^\\]\{([2-9]|\d\d+),\}")?.find(&code) {
        bail!("`{}` would only match its least: write the rest with a `*`", it.as_str());
    }

    std::fs::write(&file, format!("{upstream}\n{code}"))?;

    Ok(load_grammar_file(&file, Some("native"))?)
}

fn generate(source: &Path, grammar: &str) -> Result<()> {
    let (_, parser) = generate_parser_for_grammar(grammar, None, OptLevel::default(), &mut Vec::new())?;
    let headers = source.join("tree_sitter");

    std::fs::create_dir_all(&headers)?;
    std::fs::write(headers.join("alloc.h"), ALLOC_HEADER)?;
    std::fs::write(headers.join("array.h"), ARRAY_HEADER)?;
    std::fs::write(headers.join("parser.h"), PARSER_HEADER)?;
    std::fs::write(source.join("parser.c"), parser)?;

    Ok(())
}

fn compile(name: &str, folder: &Path, source: &Path, wasm: &Path) -> Result<()> {
    let libc = Path::new(env!("CARGO_MANIFEST_DIR")).join("libc");
    let sdk = PathBuf::from(std::env::var("WASI_SDK").context("WASI_SDK is the folder of the WASI SDK")?);
    let scanner = source.join("scanner.c");
    let mut clang = Command::new(sdk.join("bin/clang"));

    clang
        .args(["--target=wasm32-wasip1", "-fPIC", "-shared", "-Os", "-w", "-nostdlib", "-fno-exceptions"])
        .args(["-fvisibility=hidden", "-fno-builtin", "-Wl,--no-entry"])
        .arg(format!("-Wl,--allow-undefined-file={}", libc.join("runtime.txt").display()))
        .arg(format!("-Wl,--export=tree_sitter_{name}"))
        // Without it an `assert` has the folder of who builds it.
        .arg(format!("-ffile-prefix-map={}=.", folder.display()))
        .arg("-I")
        .arg(source)
        .arg("-o")
        .arg(wasm)
        .arg(source.join("parser.c"))
        .arg(libc.join("libc.c"));

    if scanner.exists() {
        clang.arg(scanner);
    }

    run(&mut clang)
}

fn files(folder: &Path) -> Result<Vec<PathBuf>> {
    let mut out = Vec::new();

    if folder.exists() {
        for file in std::fs::read_dir(folder)? {
            out.push(std::path::absolute(file?.path())?);
        }
    }

    out.sort();

    Ok(out)
}

// The licence of a grammar is the nearest one: in its folder, at the top of its repository, or here when
// it has no text. It is a file, or the folder `LICENSES`: https://reuse.software
fn license(folders: &[&Path]) -> Result<String> {
    for folder in folders {
        let reuse = folder.join("LICENSES");
        let mut text = String::new();

        if reuse.symlink_metadata().is_ok_and(|entry| entry.is_dir()) {
            text += &texts(&reuse, "")?;
        }

        for start in ["LICENSE", "LICENCE", "COPYING", "UNLICENSE", "NOTICE"] {
            text += &texts(folder, start)?;
        }

        if !text.trim().is_empty() {
            return Ok(text);
        }
    }

    bail!("it has no licence")
}

fn texts(folder: &Path, start: &str) -> Result<String> {
    let mut text = String::new();

    for entry in std::fs::read_dir(folder)? {
        let entry = entry?;
        let name = entry.file_name().to_string_lossy().to_uppercase();

        if name.starts_with(start) && entry.file_type()?.is_file() {
            text += &String::from_utf8_lossy(&std::fs::read(entry.path())?);
            text += "\n";
        }
    }

    Ok(text)
}

// The sources are someone else's: nothing of theirs runs here but the compiler over them.
fn git(folder: &Path, arguments: &[&str]) -> Result<()> {
    run(Command::new("git").args(["-c", "core.hooksPath=/dev/null", "-C"]).arg(folder).args(arguments))
}

fn run(command: &mut Command) -> Result<()> {
    let output = command.env("GIT_TERMINAL_PROMPT", "0").output()?;

    if !output.status.success() {
        bail!("{}", String::from_utf8_lossy(&output.stderr).trim());
    }

    Ok(())
}
