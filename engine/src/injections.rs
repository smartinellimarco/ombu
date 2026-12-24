use std::cmp::Reverse;
use std::collections::{BTreeMap, BTreeSet};
use std::sync::Arc;

use ropey::{LineType, Rope};
use tree_sitter::{InputEdit, Node, Range};

use crate::kept::Fact;
use crate::layer::Layer;
use crate::query::{Match, Query};
use crate::stretches::{As, Stretches};
use crate::syntax::Languages;
use crate::text::{self, moved};

pub(crate) struct Part {
    pub(crate) name: String,
    pub(crate) stretches: Stretches,
}

// What a match of `injections` says: a language and the nodes that are in it, a node that stands for what
// is after its first character, as `\"` does, or one that does for a word or for the break of a line.
#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum Injection {
    Text(Said),
    Escape { from: usize, to: usize },
    Word { from: usize, to: usize },
    Break { from: usize, to: usize },
}

#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) struct Said {
    contents: Vec<Content>,
    pattern: usize,
    name: Arc<str>,
}

#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
struct Content {
    from: usize,
    to: usize,
    kind: u16,
    holes: Vec<(usize, usize)>,
}

// The stretches that read as one: those of a match, or of the matches of a combined pattern, all of
// them, those of one same node, or those whose lines follow one another from the first.
#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
enum Group {
    Match(usize),
    Pattern(usize, Arc<str>),
    Inside(usize, Arc<str>, usize),
    Lines(usize, Arc<str>, usize),
}

struct Stretch<'a> {
    pattern: usize,
    group: Group,
    name: &'a str,
    content: &'a Content,
}

impl Fact for Injection {
    fn read(query: &Query, found: &Match, text: &Rope, out: &mut Vec<Injection>) {
        for f in &found.found {
            match query.name(f.capture) {
                "injection.escape" => out.push(Injection::Escape { from: f.from, to: f.to }),
                "injection.word" => out.push(Injection::Word { from: f.from, to: f.to }),
                "injection.break" => out.push(Injection::Break { from: f.from, to: f.to }),
                _ => {}
            }
        }

        let Some(name) = named(query, found, text) else { return };
        let says = |key| query.setting(found.pattern, key).is_some();
        let mut contents = Vec::new();

        for f in found.found.iter().filter(|f| query.name(f.capture) == "injection.content") {
            let holes = if says("injection.include-children") {
                Vec::new()
            } else {
                holes(f.node, says("injection.include-unnamed-children"))
            };

            contents.push(Content { from: f.from, to: f.to, kind: f.node.kind_id(), holes });
        }

        out.push(Injection::Text(Said { contents, pattern: found.pattern, name: name.into() }));
    }

    fn shift(&mut self, edit: &InputEdit) {
        match self {
            Injection::Text(said) => said.contents.iter_mut().for_each(|content| content.shift(edit)),
            Injection::Escape { from, to } | Injection::Word { from, to } | Injection::Break { from, to } => {
                *from = moved(*from, edit);
                *to = moved(*to, edit);
            }
        }
    }
}

// What a layer has in other languages, as its `injections` say
// (https://tree-sitter.github.io/tree-sitter/3-syntax-highlighting.html#language-injection). Where two
// stretches meet the later pattern wins, and the other keeps what is left of it; of one pattern, the
// outer does. What stands for a word or for a break is of nobody: many can read it so. A name the languages
// don't have is noted, and its stretch is left to whoever else wants it.
pub(crate) fn parts(layer: &Layer, text: &Rope, languages: &Languages, missing: &mut BTreeSet<String>) -> Vec<Part> {
    let Some(query) = layer.language.query("injections") else { return Vec::new() };
    let root = layer.tree.root_node();
    let mut stretches = Vec::new();
    let mut beside = Beside::default();

    for (i, injection) in layer.injections.facts().iter().enumerate() {
        match injection {
            Injection::Escape { from, to } => beside.put(*from, *to, As::Text),
            Injection::Word { from, to } => beside.put(*from, *to, As::Word),
            Injection::Break { from, to } => beside.put(*from, *to, As::Break),
            Injection::Text(said) => match languages.get(&*said.name) {
                Some(Some(_)) => stretches.extend(stretches_of(query, root, i, said)),
                Some(None) => {}
                None => {
                    missing.insert(said.name.to_string());
                }
            },
        }
    }

    stretches.sort_by_key(|s| (Reverse(s.pattern), s.content.from, Reverse(s.content.to)));
    join_lines(&mut stretches, text);

    let mut taken: BTreeMap<usize, usize> = BTreeMap::new();
    let mut parts: BTreeMap<Group, Part> = BTreeMap::new();

    for Stretch { group, name, content, .. } in stretches {
        let mut free = Vec::new();

        // A comment has the break of its line or doesn't, as each grammar likes. What is read with others
        // has it.
        let to = match group {
            Group::Match(_) => content.to,
            _ => text::after_break(text, content.to),
        };

        for (from, to) in pieces(content, to, &layer.stretches.ranges) {
            free.extend(left(&taken, from, to));
        }

        if free.is_empty() {
            continue;
        }

        let part =
            parts.entry(group).or_insert_with(|| Part { name: name.to_string(), stretches: Stretches::default() });

        for (from, to) in free {
            taken.insert(from, to);
            part.stretches.push(text::range(text, from, to), layer.stretches.kind(from, to).unwrap_or(As::Text));
        }
    }

    let mut parts: Vec<Part> = parts.into_values().filter(|part| part.stretches.text().next().is_some()).collect();

    for part in &mut parts {
        let mut own: BTreeMap<_, _> = part.stretches.ranges.iter().map(|r| (r.start_byte, r.end_byte)).collect();

        for (from, to, kind) in beside.of(&part.stretches.ranges) {
            let free = match kind {
                As::Text => left(&taken, from + 1, to),
                As::Word | As::Break => left(&own, from, to),
            };

            for (from, to) in free {
                own.insert(from, to);
                part.stretches.push(text::range(text, from, to), kind);
            }
        }

        taken.extend(part.stretches.text().map(|range| (range.start_byte, range.end_byte)));
    }

    parts.sort_by_key(|part| part.stretches.ranges[0].start_byte);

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

fn stretches_of<'a>(query: &Query, root: Node, i: usize, said: &'a Said) -> Vec<Stretch<'a>> {
    let Said { contents, pattern, name } = said;
    let combined = query.setting(*pattern, "injection.combined").map(|setting| setting.value.as_deref());
    let mut out = Vec::new();

    for content in contents {
        let group = match combined {
            Some(Some("lines")) => Group::Lines(*pattern, name.clone(), content.from),
            Some(Some(kind)) => Group::Inside(*pattern, name.clone(), content.inside(root, kind)),
            Some(None) => Group::Pattern(*pattern, name.clone()),
            None => Group::Match(i),
        };

        out.push(Stretch { pattern: *pattern, group, name, content });
    }

    out
}

// The lines that follow one another take the group of the first.
fn join_lines(stretches: &mut [Stretch], text: &Rope) {
    let line = |at| text.byte_to_line_idx(at, LineType::LF);

    for i in 1..stretches.len() {
        let (before, after) = stretches.split_at_mut(i);
        let (last, next) = (&before[i - 1], &mut after[0]);
        let (Group::Lines(a, x, _), Group::Lines(b, y, _)) = (&last.group, &next.group) else { continue };
        let follows = line(next.content.from) <= line(last.content.to.saturating_sub(1)) + 1;

        if a == b && x == y && follows {
            next.group = last.group.clone();
        }
    }
}

// What stands for something else in a layer: the escapes, the words and the breaks, by where each one
// starts and by where it ends.
#[derive(Default)]
struct Beside {
    by_start: BTreeMap<usize, (usize, As)>,
    by_end: BTreeMap<usize, (usize, As)>,
}

impl Beside {
    fn put(&mut self, from: usize, to: usize, kind: As) {
        self.by_end.insert(to, (from, kind));

        // A break is only of the text it is before.
        if kind != As::Break {
            self.by_start.insert(from, (to, kind));
        }
    }

    // The ones that are of a text: those it goes on into, and those that go on into it.
    fn of(&self, ranges: &[Range]) -> BTreeSet<(usize, usize, As)> {
        let mut found = BTreeSet::new();

        for range in ranges {
            let mut at = range.end_byte;

            while let Some(&(to, kind)) = self.by_start.get(&at) {
                found.insert((at, to, kind));
                at = to;
            }

            at = range.start_byte;

            while let Some(&(from, kind)) = self.by_end.get(&at) {
                found.insert((from, at, kind));
                at = from;

                if kind == As::Break {
                    break;
                }
            }
        }

        found
    }
}

impl Content {
    fn shift(&mut self, edit: &InputEdit) {
        self.from = moved(self.from, edit);
        self.to = moved(self.to, edit);

        for (from, to) in &mut self.holes {
            *from = moved(*from, edit);
            *to = moved(*to, edit);
        }
    }

    // The node of that kind it is in, or its parent when there is none. Its own kind tells it from a child
    // as long as it is.
    fn inside(&self, root: Node, kind: &str) -> usize {
        let mut node = root.descendant_for_byte_range(self.from, self.to);

        while let Some(inner) = node.filter(|node| node.kind_id() != self.kind) {
            node = inner.parent();
        }

        let parent = node.and_then(|node| node.parent());
        let mut around = parent;

        while let Some(inner) = around.filter(|node| node.kind() != kind) {
            around = inner.parent();
        }

        around.or(parent).map_or(0, |node| node.id())
    }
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

fn pieces(content: &Content, to: usize, within: &[Range]) -> Vec<(usize, usize)> {
    let &Content { from, ref holes, .. } = content;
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
