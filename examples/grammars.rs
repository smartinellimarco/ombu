use std::path::{Path, PathBuf};
use std::process::Command;
use std::sync::Mutex;
use std::sync::atomic::{AtomicUsize, Ordering};

use anyhow::{Context, Result, bail};
use tree_sitter_generate::{ALLOC_HEADER, ARRAY_HEADER, OptLevel, PARSER_HEADER, generate_parser_for_grammar};

// Builds the grammars of a table as `grammars.toml` to wasm:
//
//     WASI_SDK=<folder> cargo run --example grammars -- grammars.toml <sources> <out> [name ...]
//
// It needs git, and the WASI SDK: https://github.com/WebAssembly/wasi-sdk
//
// Next to each `lua.wasm` goes a `lua.license`, for who hands the build on.
fn main() -> Result<()> {
    let arguments: Vec<String> = std::env::args().skip(1).collect();
    let [table, sources, out, some @ ..] = arguments.as_slice() else {
        bail!("grammars <table> <sources> <out> [name ...]");
    };
    let table: toml::Table = std::fs::read_to_string(table)?.parse()?;
    let grammars: Vec<_> = table.iter().filter(|(name, _)| some.is_empty() || some.contains(name)).collect();
    let sources = std::path::absolute(sources)?;
    let out = std::path::absolute(out)?;
    let next = AtomicUsize::new(0);
    let failed = Mutex::new(Vec::new());

    std::fs::create_dir_all(&out)?;

    std::thread::scope(|scope| {
        for _ in 0..std::thread::available_parallelism().map_or(1, |n| n.get()) {
            scope.spawn(|| {
                while let Some((name, grammar)) = grammars.get(next.fetch_add(1, Ordering::Relaxed)) {
                    if let Err(e) = build(name, grammar, &sources, &out) {
                        failed.lock().unwrap().push(format!("{name}: {e:#}"));
                    }
                }
            });
        }
    });

    let failed = failed.into_inner().unwrap();

    if !failed.is_empty() {
        bail!("{} of {} failed\n{}", failed.len(), grammars.len(), failed.join("\n"));
    }

    Ok(())
}

fn build(name: &str, grammar: &toml::Value, sources: &Path, out: &Path) -> Result<()> {
    let field = |key: &str| grammar.get(key).and_then(|value| value.as_str());
    let git_url = field("git").context("no git")?;
    let rev = field("rev").context("no rev")?;
    let folder = sources.join(format!("{name}-{rev}"));
    let wasm = out.join(format!("{name}.wasm"));

    if wasm.exists() {
        return Ok(());
    }

    if !folder.join(".git/FETCH_HEAD").exists() {
        std::fs::create_dir_all(&folder)?;
        git(&folder, &["init", "-q"])?;
        git(&folder, &["fetch", "-q", "--depth", "1", git_url, rev])?;
    }

    git(&folder, &["checkout", "-qf", "FETCH_HEAD"])?;

    let source = folder.join(field("path").unwrap_or(".")).join("src");
    let scanner = source.join("scanner.c");
    let libc = Path::new(env!("CARGO_MANIFEST_DIR")).join("grammars");
    let sdk = PathBuf::from(std::env::var("WASI_SDK").context("WASI_SDK is the folder of the WASI SDK")?);
    let mut clang = Command::new(sdk.join("bin/clang"));

    if !source.join("parser.c").exists() {
        generate(&source)?;
    }

    std::fs::write(out.join(format!("{name}.license")), license(name, git_url, rev, &folder)?)?;

    clang
        .args(["--target=wasm32-wasip1", "-fPIC", "-shared", "-Os", "-w", "-nostdlib", "-fno-exceptions"])
        .args(["-fvisibility=hidden", "-fno-builtin", "-Wl,--no-entry"])
        .arg(format!("-Wl,--allow-undefined-file={}", libc.join("runtime.txt").display()))
        .arg(format!("-Wl,--export=tree_sitter_{name}"))
        .arg("-I")
        .arg(&source)
        .arg("-o")
        .arg(&wasm)
        .arg(source.join("parser.c"))
        .arg(libc.join("libc.c"));

    if scanner.exists() {
        clang.arg(scanner);
    }

    run(&mut clang)
}

// Some repositories leave out what the tool generates. It comes from `grammar.json`, which is data.
fn generate(source: &Path) -> Result<()> {
    let grammar = std::fs::read_to_string(source.join("grammar.json"))?;
    let (_, parser) = generate_parser_for_grammar(&grammar, None, OptLevel::default(), &mut Vec::new())?;
    let headers = source.join("tree_sitter");

    std::fs::create_dir_all(&headers)?;
    std::fs::write(headers.join("alloc.h"), ALLOC_HEADER)?;
    std::fs::write(headers.join("array.h"), ARRAY_HEADER)?;
    std::fs::write(headers.join("parser.h"), PARSER_HEADER)?;
    std::fs::write(source.join("parser.c"), parser)?;

    Ok(())
}

// The licence of a repository is a file at its top, or the folder `LICENSES`: https://reuse.software
fn license(name: &str, git_url: &str, rev: &str, folder: &Path) -> Result<String> {
    let mut text = format!("{name}\n{git_url}\n{rev}\n\n");
    let reuse = folder.join("LICENSES");

    if reuse.symlink_metadata().is_ok_and(|entry| entry.is_dir()) {
        text += &texts(&reuse, "")?;
    }

    for start in ["LICENSE", "LICENCE", "COPYING", "UNLICENSE", "NOTICE"] {
        text += &texts(folder, start)?;
    }

    Ok(text)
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
