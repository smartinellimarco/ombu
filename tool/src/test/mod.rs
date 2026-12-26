mod fixture;
mod indented;
mod names;
mod steps;
mod structure;
mod typed;

use std::collections::HashMap;
use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex};

use anyhow::{Result, bail};
use ombu::Syntax;
use ropey::Rope;

use crate::each::each;
use crate::library::Library;
use crate::rainbows::loose;
use crate::root;
use crate::table::Table;
use crate::unread::unread;

use fixture::Fixture;

// The tests of the queries: files of code in `languages/<language>/tests`, each named by what it tests.
pub struct Tests {
    pub library: Library,
    reading: Mutex<HashMap<String, Rope>>,
}

const KINDS: &[&str] = &["highlights", "injections", "locals", "indents", "folds", "textobjects", "tags", "rainbows"];

impl Tests {
    fn reading(&self, language: &str, text: &Rope) {
        let language = language.rsplit('+').next().unwrap_or(language);

        self.reading.lock().unwrap().insert(language.to_string(), text.clone());
    }
}

// The code of a test, and the line of its file each one is.
struct Code<'a> {
    text: &'a Rope,
    places: &'a [usize],
}

// Runs a test over many languages.
pub fn over(table: Table, names: Vec<String>, test: fn(&Tests, &str) -> Result<Vec<String>>) -> Result<()> {
    let tests = Arc::new(Tests { library: Library::new(table, root().join("grammars")), reading: Mutex::default() });
    let its = tests.clone();
    let (said, hang) =
        each(names, move |language| test(&its, language).unwrap_or_else(|e| vec![format!("{language}: {e:#}")]))?;
    let mut wrong = said.concat();

    for language in hang {
        let reading = tests.reading.lock().unwrap();
        let text = reading.get(&language).map(Rope::to_string).unwrap_or_default();

        wrong.push(format!("{language} hangs on\n{text}"));
    }

    if !wrong.is_empty() {
        bail!("{} wrong\n{}", wrong.len(), wrong.join("\n"));
    }

    Ok(())
}

pub fn queries(tests: &Tests, language: &str) -> Result<Vec<String>> {
    let library = &tests.library;
    let mut wrong = Vec::new();

    library.load(language)?;

    for (kind, query) in library.table.queries(language)? {
        if !KINDS.contains(&kind.as_str()) {
            wrong.push(format!("{language}: {kind} is no kind of query"));
        }

        for said in steps::steps(library, &query)? {
            wrong.push(format!("{language}/{kind}: {said}"));
        }

        for said in query.split("#set! injection.language \"").skip(1) {
            for name in said.split('"').next().unwrap_or_default().split('+') {
                if !library.table.entries.contains_key(name) {
                    wrong.push(format!("{language}/{kind}: {name} is no language"));
                }
            }
        }

        let is_template = query.contains("(#set! injection.written)");

        if kind == "injections" && is_template != library.table.entries[language].template {
            wrong.push(format!("{language}: a template says so in its language.toml and in its injections"));
        }
    }

    for path in files(library, language) {
        let name = path.file_name().unwrap().to_string_lossy().to_string();

        wrong.extend(wrong_language(library, language, &path)?);

        for said in of_file(tests, &with_what_it_writes(library, language, &path)?, &path, &name)? {
            wrong.push(format!("{language}/{name}:{said}"));
        }
    }

    Ok(wrong)
}

// A test with an extension of its language is a file of it.
fn wrong_language(library: &Library, language: &str, path: &Path) -> Result<Option<String>> {
    let extension = path.extension().unwrap_or_default().to_string_lossy();
    let is_its_own = library.table.entries[language].files.iter().any(|file| file.glob() == format!("*.{extension}"));
    let text = std::fs::read_to_string(path)?;
    let name = path.file_name().unwrap_or_default().to_string_lossy();
    let found = library.table.of_file(&name, &text);

    if !is_its_own || found.as_deref().is_some_and(|found| found.rsplit('+').next() == Some(language)) {
        return Ok(None);
    }

    Ok(Some(format!("{} is of {}", path.display(), found.as_deref().unwrap_or("no language"))))
}

// A test of a template is of what it writes too: `indents.yml.j2`.
fn with_what_it_writes(library: &Library, language: &str, path: &Path) -> Result<String> {
    let text = std::fs::read_to_string(path)?;
    let found = library.table.of_file(&path.file_name().unwrap_or_default().to_string_lossy(), &text);

    Ok(found.filter(|found| found.ends_with(&format!("+{language}"))).unwrap_or(language.to_string()))
}

fn of_file(tests: &Tests, language: &str, path: &Path, name: &str) -> Result<Vec<String>> {
    let kind = name.split(['.', '-']).next().unwrap_or_default();

    if kind == "indents" {
        return indented::indents(&tests.library, language, path, name);
    }

    let fixture = Fixture::read(path)?;

    tests.reading(language, &fixture.text);

    let syntax = Arc::new(tests.library.parse(&fixture.text, language, &Syntax::default())?);
    let code = Code { text: &fixture.text, places: &fixture.places };
    let mut wrong = broken(&tests.library, language, name, &code, &syntax)?;

    // An error is in no scope, nor are its brackets
    if !name.contains("broken") {
        let loose = loose(&fixture.text, &syntax);

        wrong.extend(loose.iter().map(|(line, said)| format!("{} {said}", fixture.places[line - 1])));
    }

    wrong.extend(match kind {
        "structure" => structure::structure(&fixture, &syntax, path)?,
        "injections" => names::injections(&fixture, &syntax, path, &tests.library)?,
        "highlights" => names::highlights(&fixture, &syntax, path)?,
        _ => bail!("{name} says no test"),
    });

    Ok(wrong)
}

// The grammar reads the whole text of a test, except of the ones that are about code with something wrong,
// which are called `indents-broken.c`. It does too when the last line ends with the file.
fn broken(library: &Library, language: &str, name: &str, code: &Code, syntax: &Syntax) -> Result<Vec<String>> {
    let place = |line: usize| code.places[code.places.len().min(line) - 1];
    let unread_lines = unread(code.text, syntax);

    if name.contains("broken") {
        return Ok(if unread_lines.is_empty() { vec!["nothing is broken".to_string()] } else { Vec::new() });
    }

    if !unread_lines.is_empty() {
        return Ok(unread_lines.iter().map(|(line, said)| format!("{} {said}", place(*line))).collect());
    }

    let text = Rope::from_str(code.text.to_string().trim_end_matches('\n'));
    let syntax = library.parse(&text, language, &Syntax::default())?;
    let unread_lines = unread(&text, &syntax);

    Ok(unread_lines
        .iter()
        .take(1)
        .map(|(line, said)| format!("{} {said} with no end of line at the end", place(*line)))
        .collect())
}

pub fn typed(tests: &Tests, language: &str) -> Result<Vec<String>> {
    let mut wrong = Vec::new();

    for path in files(&tests.library, language) {
        if let Some(said) = typed::at_random(tests, &with_what_it_writes(&tests.library, language, &path)?, &path)? {
            wrong.push(format!("{}: {said}", path.display()));
        }
    }

    Ok(wrong)
}

fn files(library: &Library, language: &str) -> Vec<PathBuf> {
    let Ok(files) = std::fs::read_dir(library.table.folder.join(language).join("tests")) else { return Vec::new() };

    files.map(|file| file.unwrap().path()).collect()
}
