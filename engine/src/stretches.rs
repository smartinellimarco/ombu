use ropey::Rope;
use tree_sitter::{InputEdit, Point, Range, Tree};

use crate::text::chunk_at;

const NAME: &[u8] = &[b'a'; 256];

// Where the text of a layer is: what tree-sitter calls its included ranges
// (https://tree-sitter.github.io/tree-sitter/using-parsers/3-advanced-parsing.html). One that is a word is of
// the language around, as the `{x}` of a string, and what is read there is a name as long as it.
#[derive(Clone, Default, PartialEq)]
pub(crate) struct Stretches {
    pub(crate) ranges: Vec<Range>,
    words: Vec<bool>,
}

impl Stretches {
    pub(crate) fn whole() -> Stretches {
        let end = Point { row: usize::MAX, column: usize::MAX };
        let mut whole = Stretches::default();

        whole.push(Range { start_byte: 0, end_byte: usize::MAX, start_point: Point::new(0, 0), end_point: end }, false);

        whole
    }

    pub(crate) fn push(&mut self, range: Range, is_word: bool) {
        let at = self.ranges.partition_point(|other| other.start_byte < range.start_byte);

        self.ranges.insert(at, range);
        self.words.insert(at, is_word);
    }

    pub(crate) fn has_text(&self) -> bool {
        self.words.contains(&false)
    }

    pub(crate) fn text(&self) -> impl Iterator<Item = &Range> {
        self.of(false)
    }

    pub(crate) fn is_word(&self, from: usize, to: usize) -> bool {
        let i = self.ranges.partition_point(|range| range.end_byte <= from);

        self.words.get(i) == Some(&true) && self.ranges[i].start_byte <= from && to <= self.ranges[i].end_byte
    }

    // What tree-sitter reads at a place, up to the end of the stretch at most.
    pub(crate) fn read<'a>(&self, text: &'a Rope, at: usize) -> &'a [u8] {
        let i = self.ranges.partition_point(|range| range.end_byte <= at);
        let Some(range) = self.ranges.get(i).filter(|range| range.start_byte <= at) else { return chunk_at(text, at) };
        let chunk = if self.words[i] { NAME } else { chunk_at(text, at) };

        &chunk[..chunk.len().min(range.end_byte - at)]
    }

    // The tree of `old` for a parse of these stretches. What was a word and is text now, or the other way
    // round, reads another way with no edit in it, so it is told that there was one.
    pub(crate) fn tree(&self, old: &Stretches, tree: &Tree) -> Tree {
        let mut tree = tree.clone();

        for (a, b) in [(self, old), (old, self)] {
            for range in a.of(true).filter(|range| !b.is_word(range.start_byte, range.end_byte)) {
                tree.edit(&InputEdit {
                    start_byte: range.start_byte,
                    old_end_byte: range.end_byte,
                    new_end_byte: range.end_byte,
                    start_position: range.start_point,
                    old_end_position: range.end_point,
                    new_end_position: range.end_point,
                });
            }
        }

        tree
    }

    fn of(&self, word: bool) -> impl Iterator<Item = &Range> {
        self.ranges.iter().zip(&self.words).filter(move |(_, is_word)| **is_word == word).map(|(range, _)| range)
    }
}
