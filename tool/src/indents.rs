use std::cell::RefCell;
use std::collections::{HashMap, HashSet};
use std::rc::Rc;
use std::sync::Arc;

use ombu::{Capture, Node, Syntax};
use ropey::{LineType, Rope};

// How far in the lines of a text go, as the `indents` query of its language says: the reference of what
// its captures mean, which `languages/README.md` tells in words. Columns count a tab as `tab`.
pub struct Indents<'a> {
    text: &'a Rope,
    syntax: &'a Arc<Syntax>,
    tab: usize,
    // A line asks for the ones above it until one tells, which may be the first of the file.
    places: RefCell<HashMap<usize, Rc<Place>>>,
}

// Where a line goes: in the first column of its text whatever is around it, as the text of a long string
// says, or as deep as its code. `opener` is the line that opened the string. One that is aside goes as deep as the
// code, and wherever it is, it tells nothing to the ones below.
pub enum Place {
    Margin { column: usize },
    Text { opener: usize },
    Code(Depth),
    Aside(Depth),
}

// The levels a line is in, and what they count from when it is aligned to something. `openers` are the
// lines that opened them, from the innermost out.
#[derive(Default)]
pub struct Depth {
    pub levels: isize,
    pub aligned: Option<Aligned>,
    openers: Vec<usize>,
}

// The column of an alignment, and the line that opened it.
#[derive(Clone, Copy)]
pub struct Aligned {
    pub column: usize,
    opener: usize,
}

// What ended above a blank line and goes on in it: where it starts, and if its opener is all there is.
struct Unfinished {
    from: usize,
    only_opener: bool,
}

// `$(` and `@{` are too.
const OPENERS: &[char] = &['(', '[', '{'];
const CLOSERS: &[&str] = &[")", "]", "}"];

impl Depth {
    fn open(&mut self, row: usize) {
        self.levels += 1;
        self.openers.push(row);
    }

    // The line that opened the first level after so many.
    fn opener_after(&self, levels: isize) -> Option<usize> {
        self.openers.iter().rev().nth(levels.max(0) as usize).copied().filter(|_| levels < self.levels)
    }
}

impl<'a> Indents<'a> {
    pub fn new(text: &'a Rope, syntax: &'a Arc<Syntax>, tab: usize) -> Self {
        Indents { text, syntax, tab, places: RefCell::default() }
    }

    // The columns the line `row` goes in. `size` is a level, in columns.
    pub fn columns_of(&self, row: usize, size: usize) -> usize {
        match &*self.place(row) {
            Place::Margin { column } => *column,
            Place::Text { .. } => self.columns_above(row),
            Place::Code(depth) | Place::Aside(depth) => self.columns_from_above(row, depth, size),
        }
    }

    fn columns_above(&self, row: usize) -> usize {
        let text = (0..row).rev().find(|&above| self.first(above) < self.end(above));

        text.map_or(0, |above| self.columns(self.first(above)))
    }

    // As many levels from a line above as the syntax says. A line above that is inside of something this
    // one isn't in doesn't tell, and neither do the ones up to where that opened.
    fn columns_from_above(&self, row: usize, depth: &Depth, size: usize) -> usize {
        let last = depth.aligned.map_or(0, |aligned| aligned.opener);
        let column = depth.aligned.map(|aligned| aligned.column);
        let mut above = row;

        while above > last {
            above -= 1;

            let text = self.first(above);

            if text == self.end(above) {
                continue;
            }

            match &*self.place(above) {
                Place::Margin { .. } | Place::Aside(_) => {}
                Place::Text { opener } => above = opener + 1,
                Place::Code(its) if its.aligned.map(|aligned| aligned.column) == column => {
                    match its.opener_after(depth.levels) {
                        Some(opener) if opener < above => above = opener + 1,
                        _ => return add(self.columns(text), depth.levels - its.levels, size),
                    }
                }
                Place::Code(its) => above = its.aligned.map_or(above, |aligned| aligned.opener + 1),
            }
        }

        add(column.unwrap_or(0), depth.levels, size)
    }

    pub fn place(&self, row: usize) -> Rc<Place> {
        let known = self.places.borrow().get(&row).cloned();

        known.unwrap_or_else(|| {
            let place = Rc::new(self.find_place(row));

            self.places.borrow_mut().insert(row, place.clone());

            place
        })
    }

    fn find_place(&self, row: usize) -> Place {
        let at = self.first(row);
        let last = self.text_before(at);
        let ahead = self.text_after(at);
        let is_blank = at == self.end(row);
        let mut found = self.syntax.captures(self.text, "indents", self.left(self.left(last)), self.right(at));
        let mut anchors = HashMap::new();

        for c in &mut found {
            if c.name == "anchor" {
                anchors.insert(c.group, c.from);
            }

            // A node that takes the line break after it ends before it.
            if is_blank && c.to == self.right(at) {
                c.to = at;
            }
        }

        let goes_on = if is_blank { self.goes_on(&found, row, last, at) } else { None };
        let mut opened = HashSet::new();
        let mut depth = Depth::default();
        let mut closes = false;
        let mut is_aside = false;
        let mut reaches = last;

        // `call(`: the call ended where its bracket is, and goes on all the same.
        if let Some(Unfinished { from, only_opener: true }) = goes_on {
            reaches = from;
            opened.insert(self.line(from));
            depth.open(self.line(from));
        }

        // From the innermost out: the first alignment replaces what is outside it.
        for c in found.iter().rev() {
            let anchor = anchors.get(&c.group).copied();
            let top = self.line(match anchor {
                Some(anchor) if c.name == "align" => anchor.min(c.from),
                Some(anchor) => anchor,
                None => c.from,
            });
            let is_unfinished = goes_on.as_ref().is_some_and(|it| c.from <= it.from && c.to >= reaches);
            let holds = top < row && c.from <= ahead && (c.to > at || is_unfinished);

            if c.name == "opaque" && top < row && c.to > at {
                return Place::Text { opener: top };
            }

            if c.name == "margin"
                && c.from == at
                && c.to > at
                && let Some(column) = self.margin(row)
            {
                return Place::Margin { column };
            }

            if c.name == "aside" && c.from == at && c.to > at {
                is_aside = true;
            }

            // Some closers take the blanks before them.
            if c.name == "outdent" && c.to > at && (c.from == at || self.text_after(c.from) == at) {
                closes = true;
            }

            if !holds || depth.aligned.is_some() {
                continue;
            }

            if c.name == "indent.always" {
                depth.open(top);
            }

            if c.name == "indent" && !opened.contains(&top) {
                self.open(top, &mut opened);
                depth.open(top);
            }

            // What opens on the same line, further in, already says how far to go.
            if c.name == "align" && !opened.contains(&top) {
                depth.aligned = anchor.map(|anchor| Aligned { column: self.columns(anchor), opener: top });
            }
        }

        // What closes something aligned stays aligned.
        if closes && (depth.levels > 0 || depth.aligned.is_none()) {
            depth.levels -= 1;
        }

        if is_aside { Place::Aside(depth) } else { Place::Code(depth) }
    }

    // The first column of the text `row` is in: the one of the file, or for a text inside of another, the one
    // where its first line starts. What is around it says where that line goes.
    fn margin(&self, row: usize) -> Option<usize> {
        let at = self.first(row);
        let mut top = Node::at(self.syntax, at, self.right(at))?;

        while let Some(parent) = top.parent() {
            if parent.language() != top.language() {
                let first = self.line(top.from());

                return Some(self.columns(self.first(first))).filter(|_| first < row);
            }

            top = parent;
        }

        Some(0)
    }

    // To a blank line, what ended above goes on when it is unfinished, or when it extends: to the line
    // right under it, or to one deeper than it. A line with text has its place in the tree.
    fn goes_on(&self, found: &[Capture], row: usize, last: usize, at: usize) -> Option<Unfinished> {
        let goes_on = self.unfinished(last, at);
        let mut ended = false;

        for c in found.iter().rev() {
            if c.to < last || c.to > at {
                continue;
            }

            if c.name == "extend.prevent-once" {
                ended = true;
            }

            if c.name != "extend" {
                continue;
            }

            if ended {
                ended = false;
                continue;
            }

            let is_under = self.line(last) + 1 == row;
            let is_deeper = self.columns(at) > self.columns(self.first(self.line(c.from)));

            if is_under || is_deeper {
                let only_opener = goes_on.as_ref().is_some_and(|it| it.only_opener);
                let from = goes_on.map_or(c.from, |it| it.from.max(c.from));

                return Some(Unfinished { from, only_opener });
            }
        }

        goes_on
    }

    // Where the text that ends at `last` left something open, as a call with no `)`. The parser makes up
    // a closer of no width, which a line break typed there pushes to `at`, or when it can't, an error
    // with the opener in it.
    fn unfinished(&self, last: usize, at: usize) -> Option<Unfinished> {
        let mut node = Node::at(self.syntax, self.left(last), last).filter(|_| last > 0);

        if let Some(opener) = &node
            && opener.kind().ends_with(OPENERS)
            && opener.parent().is_some_and(|parent| parent.kind() == "ERROR")
        {
            return Some(Unfinished { from: opener.from(), only_opener: true });
        }

        while let Some(open) = node.filter(|node| node.to() <= at) {
            if open.children().last().is_some_and(|closer| closer.from() == closer.to()) {
                return Some(Unfinished { from: open.from(), only_opener: false });
            }

            node = open.parent();
        }

        None
    }

    // The line `row` opened a level, and so did the ones where what it starts by closing was opened: what
    // is below `}, function () {` counts from there once.
    fn open(&self, row: usize, opened: &mut HashSet<usize>) {
        opened.insert(row);

        let mut before = self.opened_at(row);

        while let Some(row) = before.filter(|row| opened.insert(*row)) {
            before = self.opened_at(row);
        }
    }

    fn opened_at(&self, row: usize) -> Option<usize> {
        let at = self.first(row);
        let closer = Node::at(self.syntax, at, self.right(at)).filter(|node| CLOSERS.contains(&node.kind()))?;
        let mut opener = None;

        for child in closer.parent()?.children() {
            if child.from() < at && child.kind().ends_with(OPENERS) {
                opener = Some(self.line(child.from()));
            }
        }

        opener
    }

    pub fn line(&self, at: usize) -> usize {
        self.text.byte_to_line_idx(at, LineType::LF)
    }

    pub fn start(&self, row: usize) -> usize {
        self.text.line_to_byte_idx(row, LineType::LF)
    }

    // Where a line ends, before its line break.
    pub fn end(&self, row: usize) -> usize {
        let line = self.text.line(row, LineType::LF).to_string();

        self.start(row) + line.trim_end_matches('\n').trim_end_matches('\r').len()
    }

    // The first thing on a line that is no blank, or its end.
    pub fn first(&self, row: usize) -> usize {
        self.text_after(self.start(row)).min(self.end(row))
    }

    pub fn columns(&self, at: usize) -> usize {
        let before = self.text.slice(self.start(self.line(at))..at);

        before.chars().map(|c| if c == '\t' { self.tab } else { 1 }).sum()
    }

    fn text_before(&self, mut at: usize) -> usize {
        while at > 0 && self.text.byte(at - 1).is_ascii_whitespace() {
            at -= 1;
        }

        at
    }

    fn text_after(&self, mut at: usize) -> usize {
        while at < self.text.len() && self.text.byte(at).is_ascii_whitespace() {
            at += 1;
        }

        at
    }

    fn left(&self, at: usize) -> usize {
        if at == 0 { 0 } else { self.text.floor_char_boundary(at - 1) }
    }

    // `\r\n` is crossed in one step.
    fn right(&self, at: usize) -> usize {
        if at == self.text.len() {
            return at;
        }

        let to = self.text.ceil_char_boundary(at + 1);

        if self.text.byte(at) == b'\r' && to < self.text.len() && self.text.byte(to) == b'\n' { to + 1 } else { to }
    }
}

fn add(columns: usize, levels: isize, size: usize) -> usize {
    columns.saturating_add_signed(levels * size as isize)
}
