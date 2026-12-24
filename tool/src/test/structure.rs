use std::collections::{BTreeSet, HashMap};
use std::path::Path;
use std::sync::Arc;

use anyhow::Result;
use ombu::Syntax;
use ropey::{LineType, Rope};

use super::fixture::{Fixture, Said, accepts};

const KINDS: &[&str] = &["folds", "textobjects", "tags"];

// The line of a capture, its columns there, how many lines below it ends, and its name.
type Stretch = (usize, usize, usize, usize, String);

// `structure*.*`: the folds of many lines, the text objects and the tags. A line is a whole capture,
// with `+N` when it ends N lines below, and the file says every one there is.
pub fn structure(fixture: &Fixture, syntax: &Arc<Syntax>, path: &Path) -> Result<Vec<String>> {
    let found = stretches(&fixture.text, syntax);
    let mut said = BTreeSet::new();
    let mut wrong = Vec::new();

    for check in &fixture.checks {
        said.insert((check.line, check.from, check.to, check.below, check.name.clone()));
    }

    for (line, from, to, below, name) in said.difference(&found) {
        wrong.push(format!("{}:{from}-{to} +{below} {name} isn't there", fixture.places[*line]));
    }

    for (line, from, to, below, name) in found.difference(&said) {
        wrong.push(format!("{}:{from}-{to} +{below} {name} isn't said", fixture.places[*line]));
    }

    if accepts() {
        let mut lines = Vec::new();

        for (line, from, to, below, name) in found {
            let what = if below == 0 { format!("@{name}") } else { format!("@{name} +{below}") };

            lines.push(Said { line, from, to, what });
        }

        fixture.write(path, &lines)?;
    }

    Ok(wrong)
}

// A name caught many times in a match is one stretch, from the first to the last. The line break a
// stretch ends with is still of its last line.
fn stretches(text: &Rope, syntax: &Arc<Syntax>) -> BTreeSet<Stretch> {
    let mut found = BTreeSet::new();

    for kind in KINDS {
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

            if *kind != "folds" || below > 0 {
                found.insert((line, column(from), end, below, name.to_string()));
            }
        }
    }

    found
}
