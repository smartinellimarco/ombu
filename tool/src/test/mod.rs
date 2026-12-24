mod fixture;
mod indented;
mod names;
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

use fixture::Fixture;

// The tests of the queries: files of code in `languages/<language>/tests`, each named by what it tests.
pub struct Tests {
    pub library: Library,
    reading: Mutex<HashMap<String, Rope>>,
}

const KINDS: &[&str] = &["highlights", "injections", "locals", "indents", "folds", "textobjects", "tags", "rainbows"];

impl Tests {
    fn reading(&self, language: &str, text: &Rope) {
        self.reading.lock().unwrap().insert(language.to_string(), text.clone());
    }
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

        for said in query.split("#set! injection.language \"").skip(1) {
            let name = said.split('"').next().unwrap_or_default();

            if !library.table.entries.contains_key(name) {
                wrong.push(format!("{language}/{kind}: {name} is no language"));
            }
        }
    }

    for path in files(library, language) {
        let name = path.file_name().unwrap().to_string_lossy().to_string();

        wrong.extend(wrong_language(library, language, &path)?);

        for said in of_file(tests, language, &path, &name)? {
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
    let found = library.table.of_file(&format!("a.{extension}"), &text);

    if !is_its_own || found == Some(language) {
        return Ok(None);
    }

    Ok(Some(format!("{} is of {}", path.display(), found.unwrap_or("no language"))))
}

fn of_file(tests: &Tests, language: &str, path: &Path, name: &str) -> Result<Vec<String>> {
    let kind = name.split(['.', '-']).next().unwrap_or_default();

    if kind == "indents" {
        return indented::indents(&tests.library, language, path);
    }

    let fixture = Fixture::read(path)?;

    tests.reading(language, &fixture.text);

    let syntax = Arc::new(tests.library.parse(&fixture.text, language, &Syntax::default())?);
    let loose = loose(&fixture.text, &syntax);
    let mut wrong: Vec<String> = loose.iter().map(|(line, said)| format!("{line} {said}")).collect();

    wrong.extend(match kind {
        "structure" => structure::structure(&fixture, &syntax, path)?,
        "injections" => names::injections(&fixture, &syntax, path, &tests.library)?,
        "highlights" => names::highlights(&fixture, &syntax, path)?,
        _ => bail!("{name} says no test"),
    });

    Ok(wrong)
}

pub fn typed(tests: &Tests, language: &str) -> Result<Vec<String>> {
    let mut wrong = Vec::new();

    for path in files(&tests.library, language) {
        if let Some(said) = typed::at_random(tests, language, &path)? {
            wrong.push(format!("{}: {said}", path.display()));
        }
    }

    Ok(wrong)
}

fn files(library: &Library, language: &str) -> Vec<PathBuf> {
    let Ok(files) = std::fs::read_dir(library.table.folder.join(language).join("tests")) else { return Vec::new() };

    files.map(|file| file.unwrap().path()).collect()
}
