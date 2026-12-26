use std::collections::{BTreeSet, HashMap, VecDeque};
use std::ops::Range;
use std::sync::Arc;
use std::sync::atomic::AtomicBool;

use anyhow::ensure;
use ropey::Rope;
use tree_sitter::{InputEdit, Parser};

use crate::Language;
use crate::injections::{Spread, parts};
use crate::layer::{Layer, Past};
use crate::parsers;
use crate::stretches::{As, Stretches};
use crate::text::{self, Edit, input_edit};

// A name and the language it is, or none when there is no such one. `yaml+jinja` is asked as `jinja`.
pub type Languages = HashMap<String, Option<Arc<Language>>>;

// The trees of a text: the one of the file first, and after each the ones of what it has in other
// languages. `text` is what was parsed, `edits` what moved the trees since, and
// `put` what they put in the text.
#[derive(Clone, Default)]
pub struct Syntax {
    pub(crate) layers: Vec<Layer>,
    text: Rope,
    edits: Vec<InputEdit>,
    pub(crate) put: Vec<Range<usize>>,
}

pub struct Parsed {
    pub syntax: Syntax,
    pub missing: Vec<String>,
}

struct Todo {
    name: String,
    written: Option<String>,
    is_written: bool,
    language: Arc<Language>,
    stretches: Stretches,
    parent: Option<usize>,
    spread: Spread,
}

impl Syntax {
    pub fn parse(
        text: &Rope,
        name: &str,
        old: &Syntax,
        languages: &Languages,
        stop: &AtomicBool,
    ) -> anyhow::Result<Parsed> {
        // The offsets of tree-sitter are 32 bits.
        ensure!(text.len() < u32::MAX as usize, "the text is over 4 GiB");

        let mut parser = parsers::take()?;
        let parsed = Syntax::parse_with(&mut parser, text, name, old, languages, stop)?;

        parsers::give(parser);

        Ok(parsed)
    }

    // Moves the trees with the text, until the next parse. The edits go in the order they were made, and
    // each one is over a text that is already `text` up to where it ends: one at a time with the text it
    // left, or several from left to right with the last.
    pub fn shift(&mut self, text: &Rope, edits: &[Edit]) {
        let mut moves = Vec::new();

        for edit in edits {
            moves.push(input_edit(text, edit));
        }

        for layer in &mut self.layers {
            layer.shift(&moves);
        }

        for edit in &moves {
            text::put_by(&mut self.put, edit);
        }

        self.edits.extend(moves);
    }

    // Where the texts made of pieces ended, of the ones that did before a line and another piece would go on: what
    // `<% if (a) { %>` opens holds what is below it, whatever its language.
    pub fn ends_before(&self, start: usize, at: usize) -> Vec<usize> {
        let mut ends = Vec::new();

        for layer in self.layers.iter().filter(|layer| layer.spread == Spread::Pieces) {
            let around = layer.parent.is_some_and(|parent| self.is_line_of(parent, start, at));
            let end = layer.stretches.text().last().map(|range| range.end_byte);

            ends.extend(end.filter(|end| around && *end <= at));
        }

        ends
    }

    // Whether a layer is of the code of a template, and there is text that the template writes in a stretch.
    pub fn writes(&self, layer: usize, from: usize, to: usize) -> bool {
        self.written().any(|written| {
            let parent = written.parent;

            parent.is_some_and(|template| self.is_code_of(layer, template)) && written.has_text(from, to)
        })
    }

    // Whether a template is around a text of elements, or there is one at a place, as the HTML in a string: a block of
    // the template is one more.
    pub fn is_among_elements(&self, at: usize) -> bool {
        let elements = self.layers.iter().filter(|layer| layer.language.says("injection.block", "element"));

        elements.into_iter().any(|layer| layer.is_written || layer.touches(at, at + 1))
    }

    // Whether a tag of a template starts at a place, right after some of the text it writes.
    pub fn starts_a_tag(&self, at: usize) -> bool {
        let is_text = |at| self.written().any(|layer| layer.holds(at, at + 1));

        self.written().next().is_some() && !is_text(at) && (at == 0 || is_text(at - 1))
    }

    // Whether what is at a place is read as a word of the text around it, as what a template puts in.
    pub fn is_put_in(&self, at: usize) -> bool {
        self.written().any(|layer| matches!(layer.stretches.kind(at, at + 1), Some(As::Word(_))))
    }

    fn written(&self) -> impl Iterator<Item = &Layer> {
        self.layers.iter().filter(|layer| layer.is_written)
    }

    fn is_code_of(&self, layer: usize, template: usize) -> bool {
        let mut at = layer;

        while at != template {
            let Some(parent) = self.layers[at].parent else { return false };

            if parent == template && self.layers[at].is_written {
                return false;
            }

            at = parent;
        }

        true
    }

    // Whether one of its languages has a kind of query.
    pub fn has_query(&self, kind: &str) -> bool {
        self.layers.iter().any(|layer| layer.language.query(kind).is_some())
    }

    // Whether a line is of a layer, and so what the layer has open says how far in it goes: when its text is in it, or
    // its blanks are and more of the layer comes after it, or it is between its pieces. The `///` of a comment
    // is out of the text it has, and what closes a fence is out of its code. `start` is where the line starts, and `at`
    // its first character.
    pub fn is_line_of(&self, layer: usize, start: usize, at: usize) -> bool {
        let layer = &self.layers[layer];
        let goes_through = layer.holds(start, start + 1) && layer.touches(at, at + 1);

        layer.holds(at, at + 1)
            || match layer.spread {
                Spread::Place => goes_through,
                Spread::Lines => false,
                Spread::Pieces => goes_through || layer.parent.is_some_and(|it| self.is_line_of(it, start, at)),
            }
    }

    // Whether a line with nothing yet, below the last one of a layer, is of it.
    pub fn is_line_below_of(&self, layer: usize) -> bool {
        self.layers[layer].spread != Spread::Lines
    }

    fn parse_with(
        parser: &mut Parser,
        text: &Rope,
        name: &str,
        old: &Syntax,
        languages: &Languages,
        stop: &AtomicBool,
    ) -> anyhow::Result<Parsed> {
        let mut layers: Vec<Layer> = Vec::new();
        let mut missing = BTreeSet::new();
        let mut todo = VecDeque::new();

        let (name, written) = split(name);

        match languages.get(name) {
            Some(Some(language)) => {
                todo.push_back(Todo {
                    name: name.to_string(),
                    written: written.map(str::to_string),
                    is_written: false,
                    language: language.clone(),
                    stretches: Stretches::whole(),
                    parent: None,
                    spread: Spread::Place,
                });
            }
            Some(None) => {}
            None => {
                missing.insert(name.to_string());
            }
        }

        let mut before: HashMap<(*const Language, usize), &Layer> = HashMap::new();

        for layer in &old.layers {
            before.insert((Arc::as_ptr(&layer.language), layer.stretches.ranges[0].start_byte), layer);
        }

        while let Some(Todo { name, written, is_written, language, stretches, parent, spread }) = todo.pop_front() {
            let past = before.get(&(Arc::as_ptr(&language), stretches.ranges[0].start_byte)).map(|layer| Past {
                layer,
                text: &old.text,
                edits: &old.edits,
            });
            let mut layer = Layer::parse(parser, &name, &language, stretches, past, text, stop)?;

            layer.written = written;
            layer.is_written = is_written;
            layer.parent = parent;
            layer.depth = parent.map_or(0, |parent| layers[parent].depth + 1);
            layer.spread = spread;
            layers.push(layer);

            let made = layers.len() - 1;

            for part in parts(&layers[made], text, languages, &mut missing) {
                let (name, written) = split(&part.name);
                let Some(Some(language)) = languages.get(name) else { continue };

                if !is_inside_itself(&layers, made, language, &part.stretches) {
                    todo.push_back(Todo {
                        name: name.to_string(),
                        written: written.map(str::to_string),
                        is_written: part.is_written,
                        language: language.clone(),
                        stretches: part.stretches,
                        parent: Some(made),
                        spread: part.spread,
                    });
                }
            }
        }

        let syntax = Syntax { layers, text: text.clone(), edits: Vec::new(), put: Vec::new() };

        Ok(Parsed { syntax, missing: missing.into_iter().collect() })
    }
}

// `yaml+jinja`, as Pygments and GitHub call it, is a template and what it writes, which can be another one:
// `html+erb+jinja`.
pub(crate) fn split(name: &str) -> (&str, Option<&str>) {
    match name.rsplit_once('+') {
        Some((written, template)) if !written.is_empty() && !template.is_empty() => (template, Some(written)),
        _ => (name, None),
    }
}

// A language that injects itself, or one that injects it back, over the same stretch would never end.
fn is_inside_itself(layers: &[Layer], parent: usize, language: &Arc<Language>, stretches: &Stretches) -> bool {
    let mut at = Some(parent);

    while let Some(i) = at {
        if Arc::ptr_eq(&layers[i].language, language) && layers[i].stretches == *stretches {
            return true;
        }

        at = layers[i].parent;
    }

    false
}
