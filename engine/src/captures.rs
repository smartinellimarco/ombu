use std::cmp::Reverse;
use std::collections::HashMap;

use ropey::Rope;

use crate::layer::Layer;
use crate::query::Setting;
use crate::stretches::As;
use crate::syntax::Syntax;
use crate::text::{self, Text};

// `layer` is the one of its node.
pub struct Capture<'a> {
    pub name: &'a str,
    pub from: usize,
    pub to: usize,
    pub group: usize,
    pub layer: usize,
    pub settings: Vec<(&'a str, Option<&'a str>)>,
}

impl Syntax {
    // What a kind of query finds in a range, as it is painted: by start, the outer first, and on one
    // stretch the file's own first and the later pattern last.
    pub fn captures(&self, text: &Rope, kind: &str, from: usize, to: usize) -> Vec<Capture<'_>> {
        let mut found = Vec::new();
        let mut groups = 0;

        for (i, layer) in self.layers.iter().enumerate() {
            if !layer.touches(from, to) {
                continue;
            }

            let inside = self.injected(i);
            let mut captures =
                layer.captures(Text { rope: text, put: &self.put }, kind, from, to, &inside, &mut groups);

            if kind == "highlights" {
                captures.extend(layer.references(Text { rope: text, put: &self.put }, from, to, &inside, &mut groups));
            }

            for (order, mut capture) in captures.into_iter().enumerate() {
                let is_text = layer.stretches.kind(capture.from, capture.to).is_none_or(|kind| kind == As::Text);

                // What stands for a word is painted as what it is.
                if kind == "highlights" && !is_text {
                    continue;
                }

                capture.layer = i;
                (capture.from, capture.to) = layer.stretches.without_breaks(capture.from, capture.to);
                found.push((layer.depth, order, capture));
            }
        }

        found.sort_by_key(|(depth, order, c)| (c.from, Reverse(c.to), *depth, *order));

        found.into_iter().map(|(_, _, capture)| capture).collect()
    }

    fn injected(&self, layer: usize) -> Vec<(usize, usize)> {
        let mut inside = Vec::new();

        for child in self.layers.iter().filter(|child| child.parent == Some(layer)) {
            for range in child.stretches.text() {
                inside.push((range.start_byte, range.end_byte));
            }
        }

        inside.sort();

        inside
    }
}

impl Layer {
    fn captures<'a>(
        &'a self,
        text: Text,
        kind: &str,
        from: usize,
        to: usize,
        inside: &[(usize, usize)],
        groups: &mut usize,
    ) -> Vec<Capture<'a>> {
        let Some(query) = self.language.query(kind) else { return Vec::new() };
        let mut matches = query.matches(self.tree.root_node(), text, from..to);
        let mut out = Vec::new();

        matches.retain(|m| m.touches(from, to));
        matches.sort_by_key(|m| m.pattern);

        for m in matches {
            let is_local = |from: usize, to: usize| self.locals.find(&text.read(from, to), from).is_some();

            if query.not_local(m.pattern) && m.found.iter().any(|f| is_local(f.from, f.to)) {
                continue;
            }

            *groups += 1;

            for f in m.found {
                let name = query.name(f.capture);

                // One with an `#offset!` can start inside of a stretch its node isn't in.
                if name.starts_with('_') || self.is_covered(inside, text.rope, f.node.start_byte(), f.node.end_byte()) {
                    continue;
                }

                let settings = query.settings(m.pattern, f.capture).map(pair).collect();

                out.push(Capture { name, from: f.from, to: f.to, group: *groups, layer: 0, settings });
            }
        }

        out
    }

    // A reference to a local is painted as what it was defined as, over what `highlights` says. The
    // last pattern of `locals` on a node decides whether it is one, so a later capture takes it back.
    fn references<'a>(
        &'a self,
        text: Text,
        from: usize,
        to: usize,
        inside: &[(usize, usize)],
        groups: &mut usize,
    ) -> Vec<Capture<'a>> {
        let Some(query) = self.language.query("locals") else { return Vec::new() };
        let mut matches = query.matches(self.tree.root_node(), text, from..to);
        let mut last = HashMap::new();
        let mut out = Vec::new();

        matches.retain(|m| m.touches(from, to));
        matches.sort_by_key(|m| m.pattern);

        for m in matches {
            for f in m.found {
                let name = query.name(f.capture);

                if name == "local.reference" || !name.starts_with("local.") {
                    last.insert((f.from, f.to), name == "local.reference");
                }
            }
        }

        for ((from, to), is_reference) in last {
            if !is_reference || self.is_covered(inside, text.rope, from, to) {
                continue;
            }

            if let Some(definition) = self.locals.find(&text.read(from, to), from) {
                let name = query.name(definition).trim_start_matches("local.definition.");

                *groups += 1;
                out.push(Capture { name, from, to, group: *groups, layer: 0, settings: Vec::new() });
            }
        }

        out
    }

    // Inside a stretch of another language only that language speaks. What spans the whole stretch is
    // about it, and stays under. What the parser made up can be at either end of it, with no width.
    fn is_covered(&self, inside: &[(usize, usize)], text: &Rope, from: usize, to: usize) -> bool {
        let (from, to) = self.stretches.without_breaks(from, to);
        let next = inside.partition_point(|&(start, _)| start <= from);
        let Some(&(start, end)) = next.checked_sub(1).and_then(|i| inside.get(i)) else { return false };
        let is_whole = from == start && text::after_break(text, to) >= end;

        from < end && start < to && to <= end && !is_whole
    }
}

fn pair(setting: &Setting) -> (&str, Option<&str>) {
    (&setting.key, setting.value.as_deref())
}
