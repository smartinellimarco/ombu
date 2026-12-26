use std::collections::{BTreeMap, BTreeSet};
use std::path::Path;
use std::sync::Arc;
use std::time::{Duration, Instant};

use anyhow::{Result, bail};
use ombu::{Node, Syntax};
use regex::Regex;
use ropey::{LineType, Rope};

use crate::each::each;
use crate::indents::{Indents, Place};
use crate::library::Library;
use crate::rainbows::loose;
use crate::root;
use crate::table::Table;
use crate::unread::unread;

const TAB: usize = 4;
// More than this in a file is made by a program.
const BIG: u64 = 1_000_000;
// Each line asks for the tree from its root, and in a file longer than this it takes too long.
const LONG: usize = 4000;

// What the languages make of a file of real code. Every place is a line, from 1, and what is there.
#[derive(Default)]
struct Reading {
    path: String,
    language: String,
    lines: usize,
    took: Duration,
    unread: BTreeMap<usize, String>,
    elsewhere: BTreeMap<usize, String>,
    plain: BTreeMap<usize, String>,
    loose: BTreeMap<usize, String>,
}

// Reads a folder of real code, each file in the language it is. With no names it is a row per language,
// the worst first, and with some it is every place of theirs.
pub fn read(table: Table, folder: &str, names: &[String]) -> Result<()> {
    let some: BTreeSet<String> =
        if names.is_empty() { BTreeSet::new() } else { table.names_of(names)?.into_iter().collect() };
    let library = Library::new(table, root().join("grammars"));
    let mut paths = Vec::new();

    files(Path::new(folder), &mut paths)?;

    let wanted = some.clone();
    let (readings, hang) = each(paths, move |path| (path.to_string(), of_file(&library, path, &wanted)))?;
    let mut found: BTreeMap<String, Vec<Reading>> = BTreeMap::new();
    let mut failed = Vec::new();

    for (path, reading) in readings {
        match reading {
            Ok(Some(reading)) => found.entry(reading.language.clone()).or_default().push(reading),
            Ok(None) => {}
            Err(e) => failed.push(format!("{path}: {e:#}")),
        }
    }

    if some.is_empty() {
        summary(found)
    } else {
        places(found)
    }

    if !hang.is_empty() {
        bail!("these hang\n{}", hang.join("\n"));
    }

    if !failed.is_empty() {
        bail!("these fail\n{}", failed.join("\n"));
    }

    Ok(())
}

// The language of each file of a folder.
pub fn which(table: &Table, folder: &str) -> Result<()> {
    let mut paths = Vec::new();

    files(Path::new(folder), &mut paths)?;
    paths.sort();

    for path in paths {
        let text = String::from_utf8_lossy(&std::fs::read(&path)?).to_string();

        println!("{path}: {}", table.of_file(&path, &text).as_deref().unwrap_or("none"));
    }

    Ok(())
}

fn files(folder: &Path, out: &mut Vec<String>) -> Result<()> {
    for file in std::fs::read_dir(folder)? {
        let file = file?;
        let kind = file.file_type()?;

        if kind.is_dir() && file.file_name() != ".git" {
            files(&file.path(), out)?;
        }

        if kind.is_file() && file.metadata()?.len() < BIG {
            out.push(file.path().to_string_lossy().to_string());
        }
    }

    Ok(())
}

fn of_file(library: &Library, path: &str, wanted: &BTreeSet<String>) -> Result<Option<Reading>> {
    let Ok(text) = String::from_utf8(std::fs::read(path)?) else { return Ok(None) };
    let Some(name) = library.table.of_file(path, &text) else { return Ok(None) };
    // A template counts as itself, whatever it writes.
    let language = name.rsplit('+').next().unwrap_or(&name);

    if (!wanted.is_empty() && !wanted.contains(language)) || library.load(language)?.is_none() {
        return Ok(None);
    }

    let text = Rope::from_str(&text);

    // The first time it loads the languages that are inside.
    library.parse(&text, &name, &Syntax::default())?;

    let start = Instant::now();
    let syntax = Arc::new(library.parse(&text, &name, &Syntax::default())?);
    let mut reading = Reading {
        path: path.to_string(),
        language: language.to_string(),
        lines: text.len_lines(LineType::LF),
        took: start.elapsed(),
        unread: unread(&text, &syntax),
        ..Reading::default()
    };

    reading.indents(&text, &syntax);
    reading.colors(&text, &syntax);
    reading.loose = loose(&text, &syntax).into_iter().collect();

    Ok(Some(reading))
}

impl Reading {
    // Each line against where enter would leave it, from the ones above, with what a level most likely is.
    fn indents(&mut self, text: &Rope, syntax: &Arc<Syntax>) {
        if self.lines > LONG || !syntax.has_query("indents") {
            return;
        }

        let indents = Indents::new(text, syntax, TAB);
        let found = units(text, &indents, self.lines).into_iter().map(|size| self.lines_elsewhere(&indents, size));

        self.elsewhere = found.min_by_key(BTreeMap::len).unwrap_or_default();
    }

    fn lines_elsewhere(&self, indents: &Indents, size: usize) -> BTreeMap<usize, String> {
        let mut elsewhere = BTreeMap::new();

        for line in 1..self.lines {
            let at = indents.first(line);

            if at == indents.end(line)
                || self.unread.contains_key(&(line + 1))
                || matches!(*indents.place(line), Place::Text { .. })
            {
                continue;
            }

            let (found, want) = (indents.columns_of(line, size), indents.columns(at));

            if found != want {
                elsewhere.insert(line + 1, format!("enter goes to {found}, and it is in {want}"));
            }
        }

        elsewhere
    }

    // The words of the language itself, which a grammar has with no name, that no query colors.
    fn colors(&mut self, text: &Rope, syntax: &Arc<Syntax>) {
        let word = Regex::new(r"[A-Za-z_]\w+").unwrap();
        let whole = text.to_string();
        let mut colored = vec![false; whole.len()];

        for capture in syntax.captures(text, "highlights", 0, whole.len()) {
            colored[capture.from..capture.to].fill(true);
        }

        for found in word.find_iter(&whole) {
            if colored[found.start()] {
                continue;
            }

            let Some(node) = Node::at(syntax, found.start(), found.end()) else { continue };

            if !node.is_named() && node.kind() == found.as_str() {
                let said = format!("{} has no color in {}", found.as_str(), node.language());

                self.plain.insert(line_of(text, found.start()) + 1, said);
            }
        }
    }
}

fn line_of(text: &Rope, at: usize) -> usize {
    text.byte_to_line_idx(at, LineType::LF)
}

// How many columns a file goes in each time: a tab if it has them, or the two most of its lines that go in do, or half
// of the first. In one of long signatures more of them go in twice than once, and in some all do.
fn units(text: &Rope, indents: &Indents, lines: usize) -> Vec<usize> {
    let mut times: BTreeMap<usize, usize> = BTreeMap::new();
    let mut above = 0;
    let mut tabs = 0;
    let mut blanks = 0;

    for line in 0..lines {
        let at = indents.first(line);

        if at == indents.end(line) {
            continue;
        }

        let columns = indents.columns(at);

        match text.byte(indents.start(line)) {
            b'\t' => tabs += 1,
            b' ' => blanks += 1,
            _ => {}
        }

        if columns > above {
            *times.entry(columns - above).or_default() += 1;
        }

        above = columns;
    }

    if tabs > blanks {
        return vec![TAB];
    }

    let mut sizes: Vec<usize> = times.keys().copied().collect();

    sizes.sort_by_key(|size| std::cmp::Reverse(times[size]));
    sizes.truncate(2);

    if let Some(half) = sizes.first().filter(|size| **size > 2 && size.is_multiple_of(2)).map(|size| size / 2)
        && !sizes.contains(&half)
    {
        sizes.push(half);
    }

    sizes
}

fn summary(found: BTreeMap<String, Vec<Reading>>) {
    let mut rows = Vec::new();

    for (language, readings) in found {
        let lines: usize = readings.iter().map(|it| it.lines).sum();
        let share = |of: fn(&Reading) -> usize| 100.0 * readings.iter().map(of).sum::<usize>() as f64 / lines as f64;
        let (unread, elsewhere) = (share(|it| it.unread.len()), share(|it| it.elsewhere.len()));
        let plain: usize = readings.iter().map(|it| it.plain.len()).sum();
        let loose: usize = readings.iter().map(|it| it.loose.len()).sum();
        let slowest = readings.iter().max_by_key(|it| it.took).unwrap();
        let (took, path) = (slowest.took.as_millis(), slowest.path.clone());

        rows.push((unread, language, readings.len(), lines, elsewhere, plain, loose, took, path));
    }

    rows.sort_by(|a, b| b.0.total_cmp(&a.0));
    println!(
        "{:24}{:>7}{:>9}{:>10}{:>12}{:>9}{:>9}{:>9}",
        "", "files", "lines", "unread %", "elsewhere %", "plain", "loose", "ms"
    );

    for (unread, language, files, lines, elsewhere, plain, loose, took, path) in rows {
        println!(
            "{language:24}{files:>7}{lines:>9}{unread:>10.1}{elsewhere:>12.1}{plain:>9}{loose:>9}{took:>9}  {path}"
        );
    }
}

fn places(found: BTreeMap<String, Vec<Reading>>) {
    for reading in found.into_values().flatten() {
        for places in [&reading.unread, &reading.elsewhere, &reading.plain, &reading.loose] {
            for (line, said) in places {
                println!("{}:{line}: {said}", reading.path);
            }
        }
    }
}
