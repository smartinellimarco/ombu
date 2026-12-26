use std::ops::Range;

use ropey::{LineType, Rope};
use tree_sitter::{InputEdit, Node, Point, TextProvider};

// A stretch of the text that was replaced: where, what was there, and where what is there now ends.
#[derive(Clone)]
pub struct Edit {
    pub from: usize,
    pub removed: String,
    pub new_to: usize,
}

// The text as the trees have it. `put` is what went in since they were parsed.
#[derive(Clone, Copy)]
pub(crate) struct Text<'a> {
    pub(crate) rope: &'a Rope,
    pub(crate) put: &'a [Range<usize>],
}

pub(crate) struct Chunks<'a> {
    rope: &'a Rope,
    at: usize,
    to: usize,
}

impl<'a> Iterator for Chunks<'a> {
    type Item = &'a [u8];

    fn next(&mut self) -> Option<&'a [u8]> {
        if self.at >= self.to {
            return None;
        }

        let (chunk, start) = self.rope.chunk(self.at);
        let end = self.to.min(start + chunk.len());
        let bytes = &chunk.as_bytes()[self.at - start..end - start];

        self.at = end;

        Some(bytes)
    }
}

impl Text<'_> {
    // Where a stretch ended when it was read: tree-sitter gives the node before an insertion what was put.
    pub(crate) fn end(&self, from: usize, to: usize) -> usize {
        let put = self.put.iter().find(|put| from < put.start && put.start < to && to <= put.end);

        put.map_or(to, |put| put.start)
    }

    pub(crate) fn end_of(&self, node: Node) -> usize {
        self.end(node.start_byte(), node.end_byte())
    }

    pub(crate) fn read(&self, from: usize, to: usize) -> String {
        self.rope.slice(from..self.end(from, to)).to_string()
    }
}

impl<'a> TextProvider<&'a [u8]> for Text<'a> {
    type I = Chunks<'a>;

    fn text(&mut self, node: Node) -> Chunks<'a> {
        Chunks { rope: self.rope, at: node.start_byte(), to: self.end_of(node) }
    }
}

pub(crate) fn chunk_at(rope: &Rope, at: usize) -> &[u8] {
    if at >= rope.len() {
        return &[];
    }

    let (chunk, start) = rope.chunk(at);

    &chunk.as_bytes()[at - start..]
}

pub(crate) fn point(rope: &Rope, at: usize) -> Point {
    let row = rope.byte_to_line_idx(at, LineType::LF);

    Point::new(row, at - rope.line_to_byte_idx(row, LineType::LF))
}

pub(crate) fn range(rope: &Rope, from: usize, to: usize) -> tree_sitter::Range {
    tree_sitter::Range { start_byte: from, end_byte: to, start_point: point(rope, from), end_point: point(rope, to) }
}

// An edit as tree-sitter takes it, which wants the rows and columns too: a grammar that reads the
// column, as one that indents does, gets it from them.
pub(crate) fn input_edit(rope: &Rope, edit: &Edit) -> InputEdit {
    let start = point(rope, edit.from);
    let rows = edit.removed.matches('\n').count();
    let last = edit.removed.rsplit('\n').next().unwrap_or("").len();
    let column = if rows == 0 { start.column + last } else { last };

    InputEdit {
        start_byte: edit.from,
        old_end_byte: edit.from + edit.removed.len(),
        new_end_byte: edit.new_to,
        start_position: start,
        old_end_position: Point::new(start.row + rows, column),
        new_end_position: point(rope, edit.new_to),
    }
}

// Where a stretch was before an edit. One that ends in what was put had all that it replaced.
pub(crate) fn unmoved(stretch: Range<usize>, edit: &InputEdit) -> Range<usize> {
    let Range { start: mut from, end: mut to } = stretch;

    if from > edit.new_end_byte {
        from = from - edit.new_end_byte + edit.old_end_byte;
    } else {
        from = from.min(edit.start_byte);
    }

    if to >= edit.start_byte {
        to = to.max(edit.new_end_byte) - edit.new_end_byte + edit.old_end_byte;
    }

    from..to
}

// Where a position lands past an edit, as tree-sitter moves the start of a node.
pub(crate) fn moved(at: usize, edit: &InputEdit) -> usize {
    if at >= edit.old_end_byte {
        return at - edit.old_end_byte + edit.new_end_byte;
    }

    at.min(edit.new_end_byte.max(edit.start_byte))
}

// What was put in a text, after one edit more. What is typed next to it is one stretch with it.
pub(crate) fn put_by(put: &mut Vec<Range<usize>>, edit: &InputEdit) {
    let new = edit.start_byte..edit.new_end_byte;

    for it in put.iter_mut() {
        it.start = if it.start <= new.start { it.start } else { moved(it.start, edit) };
        it.end = moved(it.end, edit);
    }

    let is_insertion = edit.start_byte == edit.old_end_byte;

    if is_insertion && !put.iter().any(|it| it.start <= new.start && new.end <= it.end) {
        put.push(new);
    }
}

// Where the break of a line that ends at `at` does. What has it already ends where it does.
pub(crate) fn after_break(text: &Rope, at: usize) -> usize {
    if at > 0 && text.byte(at - 1) == b'\n' {
        return at;
    }

    let mut next = text.slice(at..).chars();

    match (next.next(), next.next()) {
        (Some('\n'), _) => at + 1,
        (Some('\r'), Some('\n')) => at + 2,
        _ => at,
    }
}

pub(crate) fn after_blanks(text: &Rope, at: usize) -> usize {
    at + text.slice(at..).chars().take_while(|c| matches!(c, ' ' | '\t')).count()
}

pub(crate) fn before_blanks(text: &Rope, at: usize) -> usize {
    let mut before = text.slice(..at).chars_at(at);
    let mut blanks = 0;

    while matches!(before.prev(), Some(' ' | '\t')) {
        blanks += 1;
    }

    at - blanks
}
