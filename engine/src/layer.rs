use std::collections::HashSet;
use std::ops::{ControlFlow, Range};
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};

use anyhow::bail;
use ropey::Rope;
use tree_sitter::{InputEdit, ParseOptions, Parser, Tree};

use crate::Language;
use crate::diff;
use crate::injections::Injection;
use crate::kept::{Fact, Kept, Side};
use crate::locals::{Local, Locals};
use crate::parsers;
use crate::text::{chunk_at, moved, unmoved};

// A stretch of the text in one language, or several that read as one: what tree-sitter calls the
// included ranges of a tree (https://tree-sitter.github.io/tree-sitter/using-parsers/3-advanced-parsing.html).
// `tree` moves with the text, and `parsed`, `injections` and `names` stay as the parse left them.
#[derive(Clone)]
pub(crate) struct Layer {
    pub(crate) name: String,
    pub(crate) language: Arc<Language>,
    pub(crate) parent: Option<usize>,
    pub(crate) depth: usize,
    pub(crate) ranges: Vec<tree_sitter::Range>,
    pub(crate) tree: Tree,
    pub(crate) locals: Locals,
    pub(crate) injections: Kept<Injection>,
    pub(crate) names: Kept<Local>,
    parsed: Tree,
    edited: bool,
}

// A layer of the last parse, the text it was in and what was edited since.
#[derive(Clone, Copy)]
pub(crate) struct Past<'a> {
    pub(crate) layer: &'a Layer,
    pub(crate) text: &'a Rope,
    pub(crate) edits: &'a [InputEdit],
}

impl Layer {
    pub(crate) fn parse(
        parser: &mut Parser,
        name: &str,
        language: &Arc<Language>,
        ranges: Vec<tree_sitter::Range>,
        past: Option<Past>,
        text: &Rope,
        stop: &AtomicBool,
    ) -> anyhow::Result<Layer> {
        if let Some(past) = past.filter(|past| past.layer.is_as_it_was(&ranges)) {
            return Ok(past.layer.moved(name, past.edits));
        }

        parsers::speak(parser, &language.grammar)?;
        parser.set_included_ranges(&ranges)?;

        let mut check = |_: &_| match stop.load(Ordering::Relaxed) {
            true => ControlFlow::Break(()),
            false => ControlFlow::Continue(()),
        };
        let options = ParseOptions::new().progress_callback(&mut check);
        let past = past.filter(|past| past.layer.covers(&ranges));
        let old = past.map(|past| &past.layer.tree);
        let Some(tree) = parser.parse_with_options(&mut |at, _| chunk_at(text, at), old, Some(options)) else {
            match stop.load(Ordering::Relaxed) {
                true => bail!("cancelled"),
                false => bail!("{}: the grammar failed", language.name()),
            }
        };
        let (was, is) = match past {
            Some(past) => changed(&past.layer.tree, &tree, past.edits, text.len(), &language.by_supertype()),
            None => (0..0, 0..usize::MAX),
        };
        let before = past.map(|past| (past, was));
        let now = Side { tree: &tree, text, stretch: is };
        let injections = read(language, "injections", &before, |layer| &layer.injections, &now);
        let names = read(language, "locals", &before, |layer| &layer.names, &now);
        let locals = Locals::new(names.facts(), tree.root_node().end_byte());

        Ok(Layer {
            name: name.to_string(),
            language: language.clone(),
            parent: None,
            depth: 0,
            ranges,
            parsed: tree.clone(),
            tree,
            locals,
            injections,
            names,
            edited: false,
        })
    }

    pub(crate) fn shift(&mut self, edits: &[InputEdit]) {
        for edit in edits {
            self.tree.edit(edit);

            for range in &mut self.ranges {
                self.edited |= is_in(edit, range);
                edit.edit_range(range);
            }
        }

        self.locals.shift(edits);
    }

    // The layer at the text of now, when no edit was in it.
    fn moved(&self, name: &str, edits: &[InputEdit]) -> Layer {
        Layer {
            name: name.to_string(),
            parsed: self.tree.clone(),
            injections: self.injections.moved(edits),
            names: self.names.moved(edits),
            ..self.clone()
        }
    }

    // A node goes over what isn't of the layer, as a tag of HTML over the code of a template, so what
    // is between its stretches counts too.
    pub(crate) fn touches(&self, from: usize, to: usize) -> bool {
        let (Some(first), Some(last)) = (self.ranges.first(), self.ranges.last()) else { return false };

        first.start_byte < to && from < last.end_byte
    }

    pub(crate) fn holds(&self, from: usize, to: usize) -> bool {
        self.ranges.iter().any(|range| range.start_byte <= from && to <= range.end_byte)
    }

    fn is_as_it_was(&self, ranges: &[tree_sitter::Range]) -> bool {
        !self.edited && self.ranges == ranges
    }

    // An old tree that ends before the new ranges do makes the lexer of tree-sitter read past its
    // memory, so it isn't given one: https://github.com/helix-editor/helix/pull/12972#issuecomment-2725410409
    fn covers(&self, ranges: &[tree_sitter::Range]) -> bool {
        let old = self.tree.root_node().byte_range();
        let (Some(first), Some(last)) = (ranges.first(), ranges.last()) else { return false };

        last.end_byte == usize::MAX || (old.start <= first.start_byte && last.end_byte <= old.end)
    }
}

// An edit in the line of a stretch, before it, is one too: some grammars read the column.
fn is_in(edit: &InputEdit, range: &tree_sitter::Range) -> bool {
    let line = range.start_byte.saturating_sub(range.start_point.column);

    line <= edit.old_end_byte && edit.start_byte <= range.end_byte
}

fn read<T: Fact>(
    language: &Language,
    kind: &str,
    before: &Option<(Past, Range<usize>)>,
    kept: fn(&Layer) -> &Kept<T>,
    now: &Side,
) -> Kept<T> {
    let Some(query) = language.query(kind) else { return Kept::default() };
    let Some((past, stretch)) = before else { return Kept::read(query, now) };
    let was = Side { tree: &past.layer.parsed, text: past.text, stretch: stretch.clone() };

    kept(past.layer).again(query, &was, past.edits, now)
}

// The stretch that changed, where it was and where it is. A byte more on each side has the nodes that
// end or start there.
fn changed(
    old: &Tree,
    new: &Tree,
    edits: &[InputEdit],
    len: usize,
    untold: &HashSet<u16>,
) -> (Range<usize>, Range<usize>) {
    let (mut from, mut to) = (len, 0);

    for edit in edits {
        from = moved(from, edit).min(edit.start_byte);
        to = moved(to, edit).max(edit.new_end_byte);
    }

    let is = diff::changed(old, new, from.min(to)..to, untold);
    let mut was = is.clone();

    for edit in edits.iter().rev() {
        was = unmoved(was, edit);
    }

    (was.start.saturating_sub(1)..was.end + 1, is.start.saturating_sub(1)..is.end + 1)
}
