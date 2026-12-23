use std::cmp::Reverse;
use std::collections::{BTreeMap, BTreeSet};
use std::sync::Arc;

use ropey::Rope;
use tree_sitter::{InputEdit, Node, Range};

use crate::kept::Fact;
use crate::layer::Layer;
use crate::query::{Match, Query};
use crate::syntax::Languages;
use crate::text::{self, moved};

pub(crate) struct Part {
    pub(crate) name: String,
    pub(crate) ranges: Vec<Range>,
}

// What a match of `injections` says: a language, and the nodes that are in it.
#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) struct Injection {
    contents: Vec<Content>,
    pattern: usize,
    name: Arc<str>,
}

#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
struct Content {
    from: usize,
    to: usize,
    holes: Vec<(usize, usize)>,
}

// The stretches that read as one: those of a match, or those of every match of a combined pattern.
#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
enum Group {
    Match(usize),
    Pattern(usize, Arc<str>),
}

struct Stretch<'a> {
    pattern: usize,
    group: Group,
    name: &'a str,
    content: &'a Content,
}

impl Fact for Injection {
    fn read(query: &Query, found: &Match, text: &Rope, out: &mut Vec<Injection>) {
        let Some(name) = named(query, found, text) else { return };
        let says = |key| query.setting(found.pattern, key).is_some();
        let mut contents = Vec::new();

        for f in found.found.iter().filter(|f| query.name(f.capture) == "injection.content") {
            let holes = if says("injection.include-children") {
                Vec::new()
            } else {
                holes(f.node, says("injection.include-unnamed-children"))
            };

            contents.push(Content { from: f.from, to: f.to, holes });
        }

        out.push(Injection { contents, pattern: found.pattern, name: name.into() });
    }

    fn shift(&mut self, edit: &InputEdit) {
        for content in &mut self.contents {
            content.from = moved(content.from, edit);
            content.to = moved(content.to, edit);

            for (from, to) in &mut content.holes {
                *from = moved(*from, edit);
                *to = moved(*to, edit);
            }
        }
    }
}

// What a layer has in other languages, as its `injections` say
// (https://tree-sitter.github.io/tree-sitter/3-syntax-highlighting.html#language-injection). Where two
// stretches meet the later pattern wins, and the other keeps what is left of it; of one pattern, the
// outer does. A name the languages don't have is noted, and its stretch is left to whoever else wants
// it.
pub(crate) fn parts(layer: &Layer, text: &Rope, languages: &Languages, missing: &mut BTreeSet<String>) -> Vec<Part> {
    let Some(query) = layer.language.query("injections") else { return Vec::new() };
    let mut stretches = Vec::new();

    for (i, injection) in layer.injections.facts().iter().enumerate() {
        match languages.get(&*injection.name) {
            Some(Some(_)) => stretches.extend(stretches_of(query, i, injection)),
            Some(None) => {}
            None => {
                missing.insert(injection.name.to_string());
            }
        }
    }

    stretches.sort_by_key(|s| (Reverse(s.pattern), s.content.from, Reverse(s.content.to)));

    let mut taken: BTreeMap<usize, usize> = BTreeMap::new();
    let mut parts: BTreeMap<Group, Part> = BTreeMap::new();

    for Stretch { group, name, content, .. } in stretches {
        let mut free = Vec::new();

        for (from, to) in pieces(content, &layer.ranges) {
            free.extend(left(&taken, from, to));
        }

        if free.is_empty() {
            continue;
        }

        let part = parts.entry(group).or_insert_with(|| Part { name: name.to_string(), ranges: Vec::new() });

        for (from, to) in free {
            taken.insert(from, to);
            part.ranges.push(text::range(text, from, to));
        }
    }

    let mut parts: Vec<Part> = parts.into_values().collect();

    for part in &mut parts {
        part.ranges.sort_by_key(|range| range.start_byte);
    }

    parts.sort_by_key(|part| part.ranges[0].start_byte);

    parts
}

// The language a match says, or the one it points at in the text: its first line, without the
// blanks around it.
fn named(query: &Query, m: &Match, text: &Rope) -> Option<String> {
    if let Some(f) = m.found.iter().find(|f| query.name(f.capture) == "injection.language") {
        let said = text.slice(f.from..f.to).to_string();
        let name = said.trim().lines().next()?.trim_end();

        return (!name.is_empty()).then(|| name.to_string());
    }

    query.setting(m.pattern, "injection.language")?.value.clone()
}

fn stretches_of<'a>(query: &Query, i: usize, injection: &'a Injection) -> Vec<Stretch<'a>> {
    let Injection { contents, pattern, name } = injection;
    let group = match query.setting(*pattern, "injection.combined") {
        Some(_) => Group::Pattern(*pattern, name.clone()),
        None => Group::Match(i),
    };
    let mut out = Vec::new();

    for content in contents {
        out.push(Stretch { pattern: *pattern, group: group.clone(), name, content });
    }

    out
}

// What is left from `from` to `to` without what is taken.
fn left(taken: &BTreeMap<usize, usize>, from: usize, to: usize) -> Vec<(usize, usize)> {
    let before = taken.range(..=from).next_back().map_or(from, |(_, &end)| end);
    let mut at = from.max(before);
    let mut out = Vec::new();

    for (&open, &close) in taken.range(from + 1..).take_while(|(open, _)| **open < to) {
        if at < open {
            out.push((at, open));
        }

        at = close;
    }

    if at < to {
        out.push((at, to));
    }

    out
}

fn holes(node: Node, only_named: bool) -> Vec<(usize, usize)> {
    let mut holes = Vec::new();

    for child in node.children(&mut node.walk()) {
        if child.is_named() || !only_named {
            holes.push((child.start_byte(), child.end_byte()));
        }
    }

    holes
}

fn pieces(content: &Content, within: &[Range]) -> Vec<(usize, usize)> {
    let &Content { from, to, ref holes } = content;
    let mut out = Vec::new();
    let first = within.partition_point(|range| range.end_byte <= from);

    for range in within[first..].iter().take_while(|range| range.start_byte < to) {
        let mut at = from.max(range.start_byte);
        let end = to.min(range.end_byte);

        for &(open, close) in holes {
            if at < open.min(end) {
                out.push((at, open.min(end)));
            }

            at = at.max(close);
        }

        if at < end {
            out.push((at, end));
        }
    }

    out
}
