use std::cmp::Reverse;
use std::collections::BTreeMap;

use anyhow::{Context, Result};
use globset::{GlobBuilder, GlobMatcher};
use regex::Regex;

use crate::table::Entry;

// Which language a file is: the reference of what `files` and `shebangs` mean. Of the globs that match
// its path the longest wins, and of the ones as long the one whose `contains` is in the text goes
// before the one with none, and the languages of an `after` before the one that says it. A file no
// glob knows is what the `#!` of its first line says. A template is of two languages, its own and the one it
// writes, which is what the rest of its name says: `a.yml.j2` is `yaml+jinja`.
pub struct Detector {
    rules: Vec<Rule>,
    shebangs: BTreeMap<String, String>,
}

struct Rule {
    language: String,
    is_template: bool,
    glob: GlobMatcher,
    contains: Option<Regex>,
    lacks: Option<Regex>,
}

impl Rule {
    fn is_an_extension(&self) -> bool {
        self.contains.is_none() && self.glob.glob().glob().starts_with("**/*.")
    }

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

                rules.push(Rule {
                    language: name.clone(),
                    is_template: entry.template,
                    glob: glob.compile_matcher(),
                    contains,
                    lacks,
                });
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

    pub fn of(&self, path: &str, text: &str) -> Option<String> {
        let head = &text[..text.floor_char_boundary(HEAD)];
        let Some(rule) = self.rules.iter().find(|rule| rule.is_of(path, head)) else {
            return self.run_by(head).map(str::to_string);
        };

        if !rule.is_template {
            return Some(rule.language.clone());
        }

        let of_its_own = self.rules.iter().find(|rule| !rule.is_template && rule.is_of(path, head));
        let written = match of_its_own {
            Some(rule) => Some(rule.language.clone()),
            None => self.written_by(&rule.language, path, head),
        };

        Some(written.map_or(rule.language.clone(), |written| format!("{written}+{}", rule.language)))
    }

    // What the name of a template says without its last extension, or without more of them. That what it writes is a
    // template too only an extension says: the signs in the text and the folder are of the outer one.
    fn written_by(&self, template: &str, path: &str, head: &str) -> Option<String> {
        let path = without_extension(path)?;
        let is_of_it = |rule: &&Rule| rule.language != template && (!rule.is_template || rule.is_an_extension());
        let rule = self.rules.iter().filter(is_of_it).find(|rule| rule.is_of(path, head));

        match rule {
            Some(rule) if rule.is_template => {
                let written = self.written_by(&rule.language, path, head);

                Some(written.map_or(rule.language.clone(), |written| format!("{written}+{}", rule.language)))
            }
            Some(rule) => Some(rule.language.clone()),
            None => self.run_by(head).map(str::to_string).or_else(|| self.written_by(template, path, head)),
        }
    }

    fn run_by(&self, head: &str) -> Option<&str> {
        self.shebangs.get(program(head)?).map(String::as_str)
    }
}

fn without_extension(path: &str) -> Option<&str> {
    let (stem, extension) = path.rsplit_once('.')?;
    let is_name = !extension.contains('/') && !stem.is_empty() && !stem.ends_with('/');

    is_name.then_some(stem)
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
