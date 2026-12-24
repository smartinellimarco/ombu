use std::path::Path;
use std::sync::Arc;

use anyhow::Result;
use ombu::{Capture, Node, Syntax};
use ropey::LineType;

use super::fixture::{Fixture, Said, accepts};
use crate::library::Library;

// `highlights*.*`: the name is the one that shows, and the file says what matters in it.
pub fn highlights(fixture: &Fixture, syntax: &Arc<Syntax>, path: &Path) -> Result<Vec<String>> {
    let captures = syntax.captures(&fixture.text, "highlights", 0, fixture.text.len());

    wrong(fixture, path, |at| shown(&captures, at).to_string())
}

// `injections*.*`: the name is the grammar the stretch is in.
pub fn injections(fixture: &Fixture, syntax: &Arc<Syntax>, path: &Path, library: &Library) -> Result<Vec<String>> {
    wrong(fixture, path, |at| match Node::at(syntax, at, at + 1) {
        Some(node) => library.table.grammar(node.language()).unwrap_or("none").to_string(),
        None => "none".to_string(),
    })
}

fn wrong(fixture: &Fixture, path: &Path, name_at: impl Fn(usize) -> String) -> Result<Vec<String>> {
    if fixture.checks.is_empty() {
        if accepts() {
            fixture.write(path, &all(fixture, name_at))?;
        }

        return Ok(vec!["it says nothing".to_string()]);
    }

    let mut wrong = Vec::new();
    let mut lines = Vec::new();

    for check in &fixture.checks {
        let mut said = check.name.clone();

        for column in check.from..check.to {
            let found = name_at(fixture.place(check.line, column));
            let is_it = found == check.name || (!check.wanted && found.starts_with(&format!("{}.", check.name)));

            if is_it != check.wanted {
                let code = fixture.text.line(check.line, LineType::LF).to_string();
                let not = if check.wanted { "" } else { "not " };
                let place = format!("{}:{column}", fixture.places[check.line]);

                wrong.push(format!("{place} {not}{}, but {found} | {}", check.name, code.trim_end()));
                said = found;

                break;
            }
        }

        let what = format!("{}{said}", if check.wanted { '@' } else { '!' });

        lines.push(Said { line: check.line, from: check.from, to: check.to, what });
    }

    if accepts() {
        fixture.write(path, &lines)?;
    }

    Ok(wrong)
}

// What a file that says nothing yet has to say: every name in it, but the ones of punctuation.
fn all(fixture: &Fixture, name_at: impl Fn(usize) -> String) -> Vec<Said> {
    let mut out: Vec<Said> = Vec::new();

    for (line, text) in fixture.text.lines(LineType::LF).enumerate() {
        let code = text.to_string();
        let mut last = "none".to_string();

        for (column, c) in code.trim_end().chars().enumerate() {
            let name = name_at(fixture.place(line, column));

            if name == last && name != "none" {
                out.last_mut().unwrap().to += 1;
            } else if name != "none" && !c.is_whitespace() {
                out.push(Said { line, from: column, to: column + 1, what: format!("@{name}") });
            } else {
                last = "none".to_string();
                continue;
            }

            last = name;
        }
    }

    out.retain(|said| !said.what.starts_with("@punctuation"));

    out
}

fn shown<'a>(captures: &'a [Capture], at: usize) -> &'a str {
    captures.iter().rfind(|c| c.from <= at && at < c.to).map_or("none", |c| c.name)
}
