use std::collections::{BTreeSet, HashMap};
use std::fmt::Write;
use std::path::{Path, PathBuf};
use std::sync::atomic::AtomicBool;
use std::sync::{Arc, Mutex, mpsc};
use std::time::Duration;

use gauchito_core::Buffer;
use ropey::{LineType, Rope};

use super::{Rng, edit, is_whole};
use crate::{Capture, Language, Languages, Node, Syntax, queries};

// The tests of the queries: files of code in `languages/<language>/`, where a line of carets says what
// the code above it is. The lines of carets are taken out before parsing, so no language needs a
// comment for them.
//
//     local n = 1
//     ^^^^^ @keyword
//           ^ !constant
//
// - `highlights*.*`: the name is the one that shows, and the file says what matters in it.
// - `injections*.*`: the same, and the name is the grammar the stretch is in.
// - `structure*.*`: the folds of many lines, the text objects and the tags. A line is a whole capture, with `+N`
//   when it ends N lines below, and the file says every one there is.
// - `indents.*`: the ones of the recipe that reads them, in `gauchito-script`.
//
// With `ACCEPT=1` the files are written again with what the queries find, to read in the diff.
struct Check {
    line: usize,
    from: usize,
    to: usize,
    below: usize,
    name: String,
    wanted: bool,
}

struct Fixture {
    text: Rope,
    checks: Vec<Check>,
}

const KINDS: &[&str] = &["highlights", "injections", "locals", "indents", "folds", "textobjects", "tags", "rainbows"];
const HANGS: Duration = Duration::from_secs(10);
const STRUCTURE: &[&str] = &["folds", "textobjects", "tags"];

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR"))
}

fn check(line: &str) -> Option<Check> {
    let start = line.find(|c| c != ' ')?;
    let carets = line[start..].chars().take_while(|c| *c == '^').count();
    let said = line[start + carets..].strip_prefix(' ')?;
    let (wanted, said) = match (said.strip_prefix('@'), said.strip_prefix('!')) {
        (Some(name), _) => (true, name),
        (_, Some(name)) => (false, name),
        _ => return None,
    };
    let (name, below) = said.split_once(" +").unwrap_or((said, "0"));
    let is_name = !name.is_empty() && name.chars().all(|c| c.is_alphanumeric() || "._-".contains(c));

    if carets == 0 || !is_name {
        return None;
    }

    Some(Check { line: 0, from: start, to: start + carets, below: below.parse().ok()?, name: name.into(), wanted })
}

fn fixture(source: &str) -> Fixture {
    let mut code = String::new();
    let mut checks = Vec::new();
    let mut lines = 0;

    for line in source.split_inclusive('\n') {
        if let Some(check) = check(line.trim_end()).filter(|_| lines > 0) {
            checks.push(Check { line: lines - 1, ..check });
        } else {
            code.push_str(line);
            lines += 1;
        }
    }

    Fixture { text: Rope::from_str(&code), checks }
}

// Loads the grammars as they are asked for, from a folder, by the names of Helix's languages, their
// file types and the programs that run them.
struct Library {
    folder: PathBuf,
    grammars: HashMap<String, String>,
    known: HashMap<String, String>,
    loaded: Mutex<Languages>,
    parsing: Mutex<HashMap<String, Rope>>,
}

impl Library {
    fn new(folder: PathBuf) -> Library {
        let table = std::fs::read_to_string(root().join("../gauchito-script/languages.toml")).unwrap();
        let table: toml::Table = table.parse().unwrap();
        let mut grammars = HashMap::new();

        for language in table["language"].as_array().unwrap() {
            let name = language["name"].as_str().unwrap();
            let grammar = language.get("grammar").map_or(name, |grammar| grammar.as_str().unwrap());

            grammars.insert(name.to_string(), grammar.replace('-', "_"));
        }

        let mut known: HashMap<_, _> = grammars.keys().map(|name| (name.clone(), name.clone())).collect();

        for key in ["shebangs", "file-types"] {
            for language in table["language"].as_array().unwrap() {
                let name = language["name"].as_str().unwrap();

                for word in language.get(key).and_then(|words| words.as_array()).into_iter().flatten() {
                    let Some(word) = word.as_str() else { continue };

                    known.entry(word.to_lowercase()).or_insert(name.to_string());
                }
            }
        }

        Library { folder, grammars, known, loaded: Mutex::default(), parsing: Mutex::default() }
    }

    // `SQL`, `rs`, `python3`, `a.py` and `#!/usr/bin/env ruby` say which language they are.
    fn named(&self, said: &str) -> Option<&String> {
        let word = said.trim().rsplit(['/', ' ']).next()?.to_lowercase();
        let program = word.trim_end_matches(|c: char| c.is_ascii_digit() || c == '.');
        let extension = word.rsplit('.').next()?;

        [word.as_str(), program, extension].iter().find_map(|name| self.known.get(*name))
    }

    fn grammar(&self, said: &str) -> &str {
        &self.grammars[self.named(said).unwrap()]
    }

    fn load(&self, name: &str) -> anyhow::Result<Option<Arc<Language>>> {
        if let Some(language) = self.loaded.lock().unwrap().get(name) {
            return Ok(language.clone());
        }

        let mut language = None;

        if let Some(name) = self.named(name) {
            let path = self.folder.join(format!("{}.wasm", self.grammar(name)));

            language = Some(Arc::new(Language::load(&path, queries(name).unwrap_or_default())?));
        }

        self.loaded.lock().unwrap().insert(name.to_string(), language.clone());

        Ok(language)
    }

    fn parse(&self, text: &Rope, name: &str, old: &Syntax) -> anyhow::Result<Syntax> {
        let mut languages = HashMap::from([(name.to_string(), self.load(name)?)]);

        loop {
            let parsed = Syntax::parse(text, name, old, &languages, &AtomicBool::new(false))?;

            if parsed.missing.is_empty() {
                return Ok(parsed.syntax);
            }

            for name in parsed.missing {
                let language = self.load(&name)?;

                languages.insert(name, language);
            }
        }
    }
}

fn place(text: &Rope, line: usize, column: usize) -> usize {
    let start = text.line_to_byte_idx(line, LineType::LF);
    let line = text.line(line, LineType::LF).to_string();

    start + line.char_indices().nth(column).map_or(line.len(), |(at, _)| at)
}

fn shown<'a>(captures: &'a [Capture], at: usize) -> &'a str {
    captures.iter().rfind(|c| c.from <= at && at < c.to).map_or("none", |c| c.name)
}

type Stretch = (usize, usize, usize, usize, String);

// The line and the columns of each capture, and how many lines below it ends. A name caught many times
// in a match is one stretch, from the first to the last. The line break a stretch ends with is still
// of its last line.
fn structure(text: &Rope, syntax: &Arc<Syntax>) -> BTreeSet<Stretch> {
    let mut found = BTreeSet::new();

    for kind in STRUCTURE {
        let mut spans: HashMap<(usize, &str), (usize, usize)> = HashMap::new();
        let captures = syntax.captures(text, kind, 0, text.len());

        for c in &captures {
            let span = spans.entry((c.group, c.name)).or_insert((c.from, c.to));

            *span = (span.0.min(c.from), span.1.max(c.to));
        }

        for ((_, name), (from, to)) in spans {
            let to = if text.slice(from..to).to_string().ends_with('\n') { to - 1 } else { to };
            let line = text.byte_to_line_idx(from, LineType::LF);
            let below = text.byte_to_line_idx(to, LineType::LF) - line;
            let column = |at: usize| text.slice(text.line_to_byte_idx(line, LineType::LF)..at).chars().count();
            let end = if below == 0 { column(to) } else { column(from) + 1 };

            if *kind == "folds" && below == 0 {
                continue;
            }

            found.insert((line, column(from), end, below, name.to_string()));
        }
    }

    found
}

// The code with its lines of carets, and what they say, below the lines they are about.
fn write(path: &Path, text: &Rope, said: &[(usize, usize, usize, String)]) {
    let mut out = String::new();

    for (i, line) in text.lines(LineType::LF).enumerate() {
        write!(out, "{line}").unwrap();

        for (_, from, to, what) in said.iter().filter(|said| said.0 == i) {
            writeln!(out, "{}{} {what}", " ".repeat(*from), "^".repeat((to - from).max(1))).unwrap();
        }
    }

    std::fs::write(path, out).unwrap();
}

fn accepts() -> bool {
    std::env::var("ACCEPT").is_ok()
}

fn wrong_structure(text: &Rope, checks: Vec<Check>, syntax: &Arc<Syntax>, path: &Path) -> Vec<String> {
    let found = structure(text, syntax);
    let mut said = BTreeSet::new();
    let mut wrong = Vec::new();

    for check in checks {
        said.insert((check.line, check.from, check.to, check.below, check.name));
    }

    for (line, from, to, below, name) in said.difference(&found) {
        wrong.push(format!("{}:{from}-{to} +{below} {name} isn't there", line + 1));
    }

    for (line, from, to, below, name) in found.difference(&said) {
        wrong.push(format!("{}:{from}-{to} +{below} {name} isn't said", line + 1));
    }

    if accepts() {
        let mut lines = Vec::new();

        for (line, from, to, below, name) in found {
            let below = if below == 0 { String::new() } else { format!(" +{below}") };

            lines.push((line, from, to, format!("@{name}{below}")));
        }

        write(path, text, &lines);
    }

    wrong
}

fn wrong_names(
    library: &Library,
    text: &Rope,
    checks: Vec<Check>,
    syntax: &Arc<Syntax>,
    kind: &str,
    path: &Path,
) -> Vec<String> {
    let captures = syntax.captures(text, "highlights", 0, text.len());
    let mut wrong = Vec::new();
    let mut lines = Vec::new();

    for check in &checks {
        let mut said = check.name.clone();

        for column in check.from..check.to {
            let at = place(text, check.line, column);
            let node = Node::at(syntax, at, at + 1);
            let found = match kind {
                "highlights" => shown(&captures, at),
                _ => node.as_ref().map_or("none", |node| library.grammar(node.language())),
            };
            let is_it = found == check.name || (!check.wanted && found.starts_with(&format!("{}.", check.name)));

            if is_it != check.wanted {
                let code = text.line(check.line, LineType::LF).to_string();
                let not = if check.wanted { "" } else { "not " };

                wrong.push(format!(
                    "{}:{column} {not}{}, but {found} | {}",
                    check.line + 1,
                    check.name,
                    code.trim_end()
                ));
                said = found.to_string();

                break;
            }
        }

        lines.push((check.line, check.from, check.to, format!("{}{said}", if check.wanted { '@' } else { '!' })));
    }

    if accepts() {
        write(path, text, &lines);
    }

    wrong
}

// The scope a bracket of the rainbows opens or closes is the node right above it, or the bracket itself,
// so its depth is its own. A scope of tags has theirs one node further down, and says so.
fn wrong_rainbows(text: &Rope, syntax: &Arc<Syntax>) -> Vec<String> {
    let mut wrong = Vec::new();
    let mut scopes: Vec<Capture> = Vec::new();

    for c in syntax.captures(text, "rainbows", 0, text.len()) {
        while scopes.last().is_some_and(|scope| scope.to <= c.from) {
            scopes.pop();
        }

        if c.name == "rainbow.scope" {
            scopes.push(c);
            continue;
        }

        if c.from < c.to && !is_of(syntax, &c, scopes.last()) {
            let line = text.byte_to_line_idx(c.from, LineType::LF) + 1;

            wrong.push(format!("{line} the rainbow of {} is in no scope", text.slice(c.from..c.to)));
        }
    }

    wrong
}

fn is_of(syntax: &Arc<Syntax>, bracket: &Capture, scope: Option<&Capture>) -> bool {
    let mut above = Node::at(syntax, bracket.from, bracket.to).unwrap();

    while let Some(parent) = above.parent().filter(|_| (above.from(), above.to()) == (bracket.from, bracket.to)) {
        above = parent;
    }

    let Some(scope) = scope else { return above.kind() == "ERROR" };
    let has_tags = scope.settings.iter().any(|(key, _)| *key == "rainbow.include-children");
    let is_its_own = (scope.from, scope.to) == (bracket.from, bracket.to);
    let is_above = (scope.from, scope.to) == (above.from(), above.to());

    has_tags || is_its_own || is_above || above.kind() == "ERROR"
}

fn wrong(library: &Library, language: &str, kind: &str, path: &Path) -> anyhow::Result<Vec<String>> {
    let Fixture { text, checks } = fixture(&std::fs::read_to_string(path)?);
    let syntax = Arc::new(library.parse(&text, language, &Syntax::default())?);
    let mut wrong = wrong_rainbows(&text, &syntax);

    wrong.extend(match kind {
        "structure" => wrong_structure(&text, checks, &syntax, path),
        _ => wrong_names(library, &text, checks, &syntax, kind, path),
    });

    Ok(wrong)
}

fn files(language: &str) -> Vec<PathBuf> {
    let Ok(files) = std::fs::read_dir(root().join("src/tests/languages").join(language)) else { return Vec::new() };

    files.map(|file| file.unwrap().path()).collect()
}

fn review(library: &Library, language: &str, out: &mut String) {
    if let Err(e) = library.load(language) {
        writeln!(out, "{language}: {e:#}").unwrap();

        return;
    }

    for (kind, query) in queries(language).unwrap() {
        if !KINDS.contains(&kind.as_str()) {
            writeln!(out, "{language}: {kind} is no kind of query").unwrap();
        }

        for said in query.split("#set! injection.language \"").skip(1) {
            let name = said.split('"').next().unwrap();

            if !library.grammars.contains_key(name) {
                writeln!(out, "{language}/{kind}: {name} is no language").unwrap();
            }
        }
    }

    for path in files(language) {
        let name = path.file_name().unwrap().to_str().unwrap();
        let stem = name.split('.').next().unwrap();
        let kind = stem.split('-').next().unwrap();

        if kind == "indents" {
            continue;
        }

        match wrong(library, language, kind, &path) {
            Ok(wrong) => wrong.iter().for_each(|wrong| writeln!(out, "{language}/{stem}:{wrong}").unwrap()),
            Err(e) => writeln!(out, "{language}/{stem}: {e:#}").unwrap(),
        }
    }
}

// What was kept of the queries through edits made at random is what they say of the whole tree.
fn edited(library: &Library, language: &str, path: &Path, rng: &mut Rng) -> anyhow::Result<Option<String>> {
    let Fixture { text, .. } = fixture(&std::fs::read_to_string(path)?);
    let mut buf = Buffer::from_rope(text);
    let mut syntax = library.parse(buf.text(), language, &Syntax::default())?;

    for step in 0..100 {
        let start = buf.version();

        for _ in 0..1 + rng.next(2) {
            let (from, to) = stretch(buf.text(), rng);
            let (some, more) = stretch(buf.text(), rng);
            let put = buf.text().slice(some..more).to_string();

            edit(&mut buf, from, to, &put);
        }

        syntax.shift(buf.text(), &buf.since(start));
        library.parsing.lock().unwrap().insert(language.to_string(), buf.text().clone());
        syntax = library.parse(buf.text(), language, &syntax)?;

        for layer in &syntax.layers {
            if !is_whole(layer, buf.text()) {
                return Ok(Some(format!("step {step}: what was kept of {} is wrong in\n{}", layer.name, buf.text())));
            }
        }
    }

    Ok(None)
}

fn stretch(text: &Rope, rng: &mut Rng) -> (usize, usize) {
    let from = text.floor_char_boundary(rng.next(text.len() + 1));
    let to = text.floor_char_boundary((from + rng.next(12)).min(text.len()));

    (from, to.max(from))
}

fn type_at_random(library: &Library, language: &str, out: &mut String) {
    for path in files(language) {
        let mut rng = Rng(0x9e3779b97f4a7c15 ^ path.as_os_str().len() as u64);

        match edited(library, language, &path, &mut rng) {
            Ok(None) => {}
            Ok(Some(wrong)) => writeln!(out, "{}: {wrong}", path.display()).unwrap(),
            Err(e) => writeln!(out, "{}: {e:#}", path.display()).unwrap(),
        }
    }
}

// It needs the wasm grammars, in the folder `GRAMMARS` says. `LANGUAGES` are the ones to test, by
// default all. The scanner of a grammar can go round forever and nothing stops it, so the threads are
// left alone: the languages that say nothing for a while are the ones that hang.
fn in_every_language(test: fn(&Library, &str, &mut String)) {
    let folder = std::env::var("GRAMMARS").expect("GRAMMARS is the folder of the wasm grammars");
    let library = Arc::new(Library::new(Path::new(&folder).to_path_buf()));
    let mut languages = BTreeSet::new();

    match std::env::var("LANGUAGES") {
        Ok(some) => languages.extend(some.split_whitespace().map(String::from)),
        Err(_) => {
            for folder in std::fs::read_dir(root().join("queries")).unwrap() {
                let name = folder.unwrap().file_name().into_string().unwrap();

                if library.grammars.contains_key(&name) {
                    languages.insert(name);
                }
            }
        }
    }

    let todo = Arc::new(Mutex::new(Vec::from_iter(languages.clone())));
    let (done, finished) = mpsc::channel();

    for _ in 0..std::thread::available_parallelism().unwrap().get() {
        let (library, todo, done) = (library.clone(), todo.clone(), done.clone());

        std::thread::spawn(move || {
            loop {
                let Some(language) = todo.lock().unwrap().pop() else { break };
                let mut out = String::new();

                test(&library, &language, &mut out);

                if done.send((language, out)).is_err() {
                    break;
                }
            }
        });
    }

    let mut wrong = String::new();

    while !languages.is_empty() {
        let Ok((language, out)) = finished.recv_timeout(HANGS) else { break };

        languages.remove(&language);
        wrong.push_str(&out);
    }

    for language in languages {
        if let Some(text) = library.parsing.lock().unwrap().get(&language) {
            writeln!(wrong, "{language} hangs on\n{text}").unwrap();
        }
    }

    assert!(wrong.is_empty(), "\n{wrong}");
}

#[test]
#[ignore]
fn every_language() {
    in_every_language(review);
}

#[test]
#[ignore]
fn every_language_typed_at_random() {
    in_every_language(type_at_random);
}
