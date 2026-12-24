use std::cmp::Reverse;
use std::collections::BTreeMap;

use anyhow::{Context, Result};
use globset::{GlobBuilder, GlobMatcher};
use regex::Regex;

use crate::table::Entry;

// Which language a file is: the reference of what `files` and `shebangs` mean. Of the globs that match
// its path the longest wins, and of the ones as long the one whose `contains` is in the text goes
// before the one with none, and the languages of an `after` before the one that says it. A file no
// glob knows is what the `#!` of its first line says.
pub struct Detector {
    rules: Vec<Rule>,
    shebangs: BTreeMap<String, String>,
}

struct Rule {
    language: String,
    glob: GlobMatcher,
    contains: Option<Regex>,
    lacks: Option<Regex>,
}

impl Rule {
    fn is_of(&self, path: &str, head: &str) -> bool {
        self.glob.is_match(path)
            && self.contains.as_ref().is_none_or(|contains| contains.is_match(head))
            && !self.lacks.as_ref().is_some_and(|lacks| lacks.is_match(head))
    }
}

// The start of a file is enough to know it.
const HEAD: usize = 50_000;

impl Detector {
    pub fn new(entries: &BTreeMap<String, Entry>) -> Result<Detector> {
        let mut rules = Vec::new();
        let mut shebangs = BTreeMap::new();

        for (name, entry) in entries {
            for file in &entry.files {
                let glob = file.glob();
                let anywhere = if glob.starts_with('/') { glob.to_string() } else { format!("**/{glob}") };
                let glob = GlobBuilder::new(&anywhere).literal_separator(true).build().with_context(|| name.clone())?;
                let contains = file.contains().map(Regex::new).transpose().with_context(|| name.clone())?;
                let lacks = file.lacks().map(Regex::new).transpose().with_context(|| name.clone())?;

                rules.push(Rule { language: name.clone(), glob: glob.compile_matcher(), contains, lacks });
            }

            for program in &entry.shebangs {
                shebangs.insert(program.clone(), name.clone());
            }
        }

        rules.sort_by_key(|rule| {
            (Reverse(rule.glob.glob().glob().len()), rule.contains.is_none(), turn(entries, &rule.language))
        });

        Ok(Detector { rules, shebangs })
    }

    pub fn of(&self, path: &str, text: &str) -> Option<&str> {
        let head = &text[..text.floor_char_boundary(HEAD)];

        for rule in &self.rules {
            if rule.is_of(path, head) {
                return Some(&rule.language);
            }
        }

        self.shebangs.get(program(head)?).map(String::as_str)
    }
}

// How many go before a language, one after the other.
fn turn(entries: &BTreeMap<String, Entry>, name: &str) -> usize {
    entries[name].after.iter().map(|before| turn(entries, before) + 1).max().unwrap_or(0)
}

// `#!/usr/bin/env -S python3.12 -u` runs `python`.
fn program(text: &str) -> Option<&str> {
    let line = text.lines().next()?.strip_prefix("#!")?;
    let mut words = line.split_whitespace().map(|word| word.rsplit('/').next().unwrap_or(word));
    let mut program = words.next()?;

    if program == "env" {
        program = words.find(|word| !word.starts_with('-') && !word.contains('='))?;
    }

    let name = program.trim_end_matches(|c: char| c.is_ascii_digit() || c == '.');

    Some(name)
}
