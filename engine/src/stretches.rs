use ropey::Rope;
use tree_sitter::{InputEdit, Point, Range, Tree};

use crate::text::chunk_at;

const NAME: &[u8] = &[b'a'; 256];
const CAPITAL: &[u8] = &[b'A'; 256];
const NUMBER: &[u8] = &[b'1'; 256];
const BREAKS: &[u8] = &[b'\n'; 256];

// What a stretch is read as: its own text, or one as long that stands for it. The `{x}` of a string is a
// word, and the `<%` of a template is the break of a line.
#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum As {
    Text,
    Word(Word),
    Break,
}

// How a language reads a word.
#[derive(Clone, Copy, Default, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum Word {
    #[default]
    Name,
    Capital,
    Number,
    Break,
}

// Where the text of a layer is: what tree-sitter calls its included ranges
// (https://tree-sitter.github.io/tree-sitter/using-parsers/3-advanced-parsing.html). One that isn't read as
// its text is of the language around.
#[derive(Clone, Default, PartialEq)]
pub(crate) struct Stretches {
    pub(crate) ranges: Vec<Range>,
    kinds: Vec<As>,
}

impl Stretches {
    pub(crate) fn whole() -> Stretches {
        let end = Point { row: usize::MAX, column: usize::MAX };
        let mut whole = Stretches::default();

        whole.push(
            Range { start_byte: 0, end_byte: usize::MAX, start_point: Point::new(0, 0), end_point: end },
            As::Text,
        );

        whole
    }

    pub(crate) fn push(&mut self, range: Range, kind: As) {
        let at = self.ranges.partition_point(|other| other.start_byte < range.start_byte);

        self.ranges.insert(at, range);
        self.kinds.insert(at, kind);
    }

    pub(crate) fn text(&self) -> impl Iterator<Item = &Range> {
        self.ranges.iter().zip(&self.kinds).filter(|(_, kind)| **kind == As::Text).map(|(range, _)| range)
    }

    // A word is read as the language of the layer says, and not as the one around did.
    pub(crate) fn read_words(&mut self, read: impl Fn(&Range) -> Word) {
        for (range, kind) in self.ranges.iter().zip(&mut self.kinds) {
            if let As::Word(word) = kind {
                *word = read(range);
            }
        }
    }

    // What a place is read as, when one stretch has it whole.
    pub(crate) fn kind(&self, from: usize, to: usize) -> Option<As> {
        let i = self.ranges.partition_point(|range| range.end_byte <= from);
        let range = self.ranges.get(i)?;

        (range.start_byte <= from && to <= range.end_byte).then(|| self.kinds[i])
    }

    // Where the text goes on from a place, which can be in none of the stretches, and where that one ends.
    pub(crate) fn after_gap(&self, at: usize) -> usize {
        self.from(at).map_or(at, |range| at.max(range.start_byte))
    }

    pub(crate) fn end_from(&self, at: usize) -> usize {
        self.from(at).map_or(at, |range| range.end_byte)
    }

    // And the same towards the start.
    pub(crate) fn before_gap(&self, at: usize) -> usize {
        self.to(at).map_or(at, |range| at.min(range.end_byte))
    }

    pub(crate) fn start_to(&self, at: usize) -> usize {
        self.to(at).map_or(at, |range| range.start_byte)
    }

    fn from(&self, at: usize) -> Option<&Range> {
        self.ranges.get(self.ranges.partition_point(|range| range.end_byte <= at))
    }

    fn to(&self, at: usize) -> Option<&Range> {
        self.ranges[..self.ranges.partition_point(|range| range.start_byte < at)].last()
    }

    // A node with no break where it starts nor where it ends: they are of the language around.
    pub(crate) fn without_breaks(&self, mut from: usize, mut to: usize) -> (usize, usize) {
        let breaks = |at| matches!(self.kind(at, at + 1), Some(As::Break | As::Word(Word::Break)));

        while from < to && breaks(from) {
            from += 1;
        }

        while from < to && breaks(to - 1) {
            to -= 1;
        }

        (from, to)
    }

    // What tree-sitter reads at a place, up to the end of the stretch at most.
    pub(crate) fn read<'a>(&self, text: &'a Rope, at: usize) -> &'a [u8] {
        let i = self.ranges.partition_point(|range| range.end_byte <= at);
        let Some(range) = self.from(at).filter(|range| range.start_byte <= at) else { return chunk_at(text, at) };
        let chunk = match self.kinds[i] {
            As::Text => chunk_at(text, at),
            As::Word(Word::Name) => NAME,
            As::Word(Word::Capital) => CAPITAL,
            As::Word(Word::Number) => NUMBER,
            As::Break | As::Word(Word::Break) => BREAKS,
        };

        &chunk[..chunk.len().min(range.end_byte - at)]
    }

    // The tree of `old` for a parse of these stretches. What was a word and is text now, or the other way
    // round, reads another way with no edit in it, so the tree is told that there was one.
    pub(crate) fn tree(&self, old: &Stretches, tree: &Tree) -> Tree {
        let mut tree = tree.clone();

        for (a, b) in [(self, old), (old, self)] {
            for (range, kind) in a.ranges.iter().zip(&a.kinds) {
                if *kind == As::Text || b.kind(range.start_byte, range.end_byte) == Some(*kind) {
                    continue;
                }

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
}
