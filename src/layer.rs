use std::ops::ControlFlow;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};

use anyhow::bail;
use ropey::Rope;
use tree_sitter::{InputEdit, ParseOptions, Parser, Range, Tree};

use crate::Language;
use crate::locals::Locals;
use crate::parsers;
use crate::text::chunk_at;

// A stretch of the text in one language, or several that read as one: what tree-sitter calls the
// included ranges of a tree (https://tree-sitter.github.io/tree-sitter/using-parsers/3-advanced-parsing.html).
#[derive(Clone)]
pub(crate) struct Layer {
    pub(crate) name: String,
    pub(crate) language: Arc<Language>,
    pub(crate) parent: Option<usize>,
    pub(crate) depth: usize,
    pub(crate) ranges: Vec<Range>,
    pub(crate) tree: Tree,
    pub(crate) locals: Locals,
}

impl Layer {
    pub(crate) fn parse(
        parser: &mut Parser,
        name: &str,
        language: &Arc<Language>,
        ranges: Vec<Range>,
        before: Option<&Layer>,
        text: &Rope,
        stop: &AtomicBool,
    ) -> anyhow::Result<Layer> {
        if let Some(before) = before.filter(|before| before.is_as_it_was(&ranges)) {
            return Ok(Layer { name: name.to_string(), ..before.clone() });
        }

        parsers::speak(parser, &language.grammar)?;
        parser.set_included_ranges(&ranges)?;

        let mut check = |_: &_| match stop.load(Ordering::Relaxed) {
            true => ControlFlow::Break(()),
            false => ControlFlow::Continue(()),
        };
        let options = ParseOptions::new().progress_callback(&mut check);
        let old = before.filter(|before| before.covers(&ranges)).map(|before| &before.tree);
        let Some(tree) = parser.parse_with_options(&mut |at, _| chunk_at(text, at), old, Some(options)) else {
            match stop.load(Ordering::Relaxed) {
                true => bail!("cancelled"),
                false => bail!("{}: the grammar failed", language.name()),
            }
        };
        let locals = match language.query("locals") {
            Some(query) => Locals::read(query, tree.root_node(), text),
            None => Locals::default(),
        };

        Ok(Layer { name: name.to_string(), language: language.clone(), parent: None, depth: 0, ranges, tree, locals })
    }

    pub(crate) fn shift(&mut self, edits: &[InputEdit]) {
        for edit in edits {
            self.tree.edit(edit);

            for range in &mut self.ranges {
                edit.edit_range(range);
            }
        }

        self.locals.shift(edits);
    }

    pub(crate) fn touches(&self, from: usize, to: usize) -> bool {
        let first = self.ranges.partition_point(|range| range.end_byte <= from);

        self.ranges.get(first).is_some_and(|range| range.start_byte < to)
    }

    pub(crate) fn holds(&self, from: usize, to: usize) -> bool {
        self.ranges.iter().any(|range| range.start_byte <= from && to <= range.end_byte)
    }

    fn is_as_it_was(&self, ranges: &[Range]) -> bool {
        !self.tree.root_node().has_changes() && self.ranges == ranges
    }

    // An old tree that ends before the new ranges do makes the lexer of tree-sitter read past its
    // memory, so it isn't given one: https://github.com/helix-editor/helix/pull/12972#issuecomment-2725410409
    fn covers(&self, ranges: &[Range]) -> bool {
        let old = self.tree.root_node().byte_range();
        let (Some(first), Some(last)) = (ranges.first(), ranges.last()) else { return false };

        last.end_byte == usize::MAX || (old.start <= first.start_byte && last.end_byte <= old.end)
    }
}
