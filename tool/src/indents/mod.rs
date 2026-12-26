mod brackets;
mod open;
mod templates;

use std::cell::RefCell;
use std::cmp::Reverse;
use std::collections::{HashMap, HashSet};
use std::rc::Rc;
use std::sync::Arc;

use ombu::{Capture, Node, Syntax};
use ropey::{LineType, Rope};

use brackets::{Key, Pair};

// How far in the lines of a text go, as the `indents` query of its language says: the reference of what
// its captures mean, which `languages/README.md` tells in words. Columns count a tab as `tab`.
pub struct Indents<'a> {
    text: &'a Rope,
    syntax: &'a Arc<Syntax>,
    tab: usize,
    // A line asks for the ones above it until one tells, which may be the first of the file.
    places: RefCell<HashMap<usize, Rc<Place>>>,
    in_the_tree: RefCell<HashMap<usize, Rc<Place>>>,
    said: RefCell<HashMap<usize, Rc<Vec<Capture<'a>>>>>,
    pairs: RefCell<HashMap<Key, Rc<Vec<Pair>>>>,
}

// Where a line goes: in the first column of its text whatever is around it, as the text of a long string
// says, or as deep as its code. `opener` is the line that opened the string. One that is aside goes as deep as the
// code, or where the others like it are, and it tells nothing to the ones that aren't. One that starts with the sign that
// goes on with the ones above counts from the one `above`, whatever it opens.
pub enum Place {
    Margin { column: usize },
    Text { opener: usize },
    Continued { above: usize, levels: usize },
    Code(Depth),
    Aside(Depth),
}

// The levels a line is in, and what they count from when it is aligned to something. `openers` are the
// lines that opened them, from the innermost out. `closes` is whether the line starts by closing one. `joined` is the
// first of the lines it is one with, as the ones that end in a `\` are, and `is_head` whether the ones joined to it go
// two levels in. `ends` is the line of the tag of a template it ends.
#[derive(Clone, Default)]
pub struct Depth {
    pub levels: isize,
    pub aligned: Option<Aligned>,
    openers: Vec<Opener>,
    pub closes: bool,
    joined: Option<usize>,
    is_head: bool,
    ends: Option<usize>,
}

// A line that opened a level, and what did it: where it starts, and where the innermost of what opens there and is whole
// does, as brackets and the body of a function are.
#[derive(Clone, Copy)]
struct Opener {
    row: usize,
    from: usize,
    whole: Option<usize>,
}

// The column of an alignment, and the line that opened it.
#[derive(Clone, Copy)]
pub struct Aligned {
    pub column: usize,
    opener: usize,
}

// `$(` and `@{` are openers too.
const OPENERS: &[char] = &['(', '[', '{'];
const CLOSERS: &[char] = &[')', ']', '}'];

impl Depth {
    fn open(&mut self, opener: Opener) {
        self.levels += 1;
        self.openers.push(opener);
    }

    // The lines that opened the levels it is in, from the outermost in.
    fn levels_from_outside(&self) -> impl Iterator<Item = Opener> {
        let mut openers = self.openers.clone();

        openers.sort_by_key(|opener| opener.row);
        openers.into_iter().take(self.levels.max(0) as usize)
    }

    // The line that opened what it starts by closing.
    fn closed(&self) -> Option<usize> {
        let mut openers = self.openers.clone();

        openers.sort_by_key(|opener| opener.row);

        openers
            .get(self.levels.max(0) as usize)
            .map(|opener| opener.row)
            .filter(|_| self.closes && self.aligned.is_none())
    }

    // The line that opened the outermost of the levels it is in and `other` isn't. One same line opens the parameters of
    // a function and its body, and a `throws` that goes on below the parameters is as far in as they are.
    fn opener_out_of(&self, other: &Depth) -> Option<usize> {
        let mut others = other.levels_from_outside();

        for opener in self.levels_from_outside() {
            let is_apart = |it: Opener| it.whole == Some(it.from) && opener.whole.is_some_and(|from| from != it.from);
            let is_in_it = |it: Opener| it.row == opener.row && !is_apart(it);

            if !others.next().is_some_and(is_in_it) {
                return Some(opener.row);
            }
        }

        None
    }
}

impl<'a> Indents<'a> {
    pub fn new(text: &'a Rope, syntax: &'a Arc<Syntax>, tab: usize) -> Self {
        Indents {
            text,
            syntax,
            tab,
            places: RefCell::default(),
            in_the_tree: RefCell::default(),
            said: RefCell::default(),
            pairs: RefCell::default(),
        }
    }

    // The columns the line `row` goes in. `size` is a level, in columns.
    pub fn columns_of(&self, row: usize, size: usize) -> usize {
        let row = self.first_blank(row);

        if self.is_under_a_comment(row) {
            return self.columns(self.first(row));
        }

        match &*self.place(row) {
            Place::Margin { column } => *column,
            Place::Text { .. } => self.columns_above(row),
            Place::Continued { above, levels } => self.columns(self.first(*above)) + levels * size,
            Place::Code(depth) => self.columns_from_above(row, depth, size),
            Place::Aside(depth) => {
                let column = self.columns_from_above(row, depth, size);

                self.aside_above(row, column, size).unwrap_or(column)
            }
        }
    }

    // Blank lines say nothing: one goes where the first of the ones above it does.
    fn first_blank(&self, row: usize) -> usize {
        let is_blank = |row: usize| self.first(row) == self.end(row);
        let mut first = row;

        while first > 0 && is_blank(first) && is_blank(first - 1) {
            first -= 1;
        }

        first
    }

    // An `#endif` goes where its `#if` is. A file has the rest of its directives with the code or out of it, all of them,
    // and its `public:` some columns further in: a line whose code goes in `column` is as far from it as the last one above
    // is from its own. One with the code in the first column says nothing.
    fn aside_above(&self, row: usize, column: usize, size: usize) -> Option<usize> {
        if let Some(opener) = self.row_it_ends(row) {
            return Some(self.columns(self.first(opener)));
        }

        let mut above = row;

        while let Some(last) = self.asides_above(above).next() {
            above = self.line(last);

            while let Some(opener) = self.row_it_ends(above) {
                above = opener;
            }

            let Place::Aside(depth) = &*self.place(above) else { continue };
            let (its, code) = (self.columns(self.first(above)), self.columns_from_above(above, depth, size));

            if its > 0 || code > 0 {
                return Some(if its == 0 { 0 } else { (column + its).saturating_sub(code) });
            }
        }

        None
    }

    // The line that starts with the `#if`, or with its last `#else`, that an `#endif` is of.
    pub fn row_it_ends(&self, row: usize) -> Option<usize> {
        if let Place::Aside(Depth { ends: Some(opener), .. }) = *self.place_in_the_tree(row) {
            return Some(opener).filter(|&row| self.is_a_tag(row));
        }

        if !self.says("closer", self.first(row)) {
            return None;
        }

        let mut ended = 0;

        for above in self.asides_above(row) {
            let opens = self.says("opener", above);
            let closes = self.says("closer", above);

            if opens && ended == 0 {
                return Some(self.line(above)).filter(|&row| self.first(row) == above);
            }

            if opens && !closes {
                ended -= 1;
            }

            if closes && !opens {
                ended += 1;
            }
        }

        None
    }

    // Where the `aside`s above a line start, from the last one up, asked by pieces that grow.
    fn asides_above(&self, row: usize) -> impl Iterator<Item = usize> {
        let first = (row.saturating_sub(32), row);
        let next = |&(from, to): &(usize, usize)| (from > 0).then(|| (from.saturating_sub((to - from) * 2), from));

        std::iter::successors(Some(first), next).flat_map(|(from, to)| self.asides(from, to))
    }

    fn asides(&self, from: usize, to: usize) -> Vec<usize> {
        let mut asides = Vec::new();

        for c in self.syntax.captures(self.text, "indents", self.start(from), self.start(to)).iter().rev() {
            if c.name == "aside" && (from..to).contains(&self.line(c.from)) {
                asides.push(c.from);
            }
        }

        asides.extend((from..to).filter(|&row| self.is_a_tag(row)).map(|row| self.first(row)));
        asides.sort_by_key(|&at| Reverse(at));

        asides
    }

    fn columns_above(&self, row: usize) -> usize {
        let text = (0..row).rev().find(|&above| self.first(above) < self.end(above));

        text.map_or(0, |above| self.columns(self.first(above)))
    }

    // As many levels from a line above as the syntax says. What is below an `end` goes as deep as what it ends, which some
    // write in another column, and what is below an `else`, as the `else` says.
    fn columns_from_above(&self, row: usize, depth: &Depth, size: usize) -> usize {
        let Some((above, levels)) = self.levels_from_above(row, depth, size) else {
            return add(depth.aligned.map_or(0, |aligned| aligned.column), depth.levels, size);
        };

        let opener = if levels > 0 { None } else { self.opener_of(above, depth.closed(), size) };

        add(self.columns(self.first(opener.unwrap_or(above))), levels, size)
    }

    // The line that opened what the line `row` starts by closing, which goes where its code does and isn't `other`.
    fn opener_of(&self, row: usize, other: Option<usize>, size: usize) -> Option<usize> {
        let Place::Code(its) = &*self.place(row) else { return None };
        let opener = its.closed().filter(|&opener| Some(opener) != other)?;
        let Place::Code(depth) = &*self.place(opener) else { return None };

        if depth.levels != its.levels || depth.aligned.is_some() || depth.closes {
            return None;
        }

        let (above, levels) = self.levels_from_above(opener, depth, size).unwrap_or((opener, 0));
        let columns = add(self.columns(self.first(above)), levels, size);

        (self.columns(self.first(opener)) == columns).then_some(opener)
    }

    // A line above, and how many more levels than that one `row` goes in. One that is inside of something this
    // one isn't in doesn't tell, and neither do the ones up to where that opened. A comment
    // can be in the end of what is above it and be of what is below, and code commented out can be in the first column
    // wherever it is.
    fn levels_from_above(&self, row: usize, depth: &Depth, size: usize) -> Option<(usize, isize)> {
        let last = depth.aligned.map_or(0, |aligned| aligned.opener);
        let column = depth.aligned.map(|aligned| aligned.column);
        let is_inside = depth.levels > 0 || column.is_some();
        let mut above = row;

        while above > last {
            above -= 1;

            let text = self.first(above);

            if text == self.end(above) || self.is_rest_of_a_comment(above) {
                continue;
            }

            let is_out = is_inside && self.columns(text) == 0;

            match &*self.place(above) {
                Place::Margin { .. } | Place::Continued { .. } => {}
                Place::Aside(its) if !(its.closes && self.is_levels_in(above, its, size)) => {}
                Place::Code(its) if (is_out || its.levels != depth.levels) && self.is_comment(text) => {}
                Place::Text { opener } => above = opener + 1,
                Place::Code(its) | Place::Aside(its) if its.aligned.map(|aligned| aligned.column) == column => {
                    match its.opener_out_of(depth) {
                        Some(opener) if opener < above => above = opener + 1,
                        _ => return Some((above, depth.levels - its.levels)),
                    }
                }
                Place::Code(its) | Place::Aside(its) => above = its.aligned.map_or(above, |aligned| aligned.opener + 1),
            }
        }

        None
    }

    // If a line is where its code goes, or whole levels further in. A `public:` with a blank before it isn't.
    fn is_levels_in(&self, row: usize, depth: &Depth, size: usize) -> bool {
        let (its, code) = (self.columns(self.first(row)), self.columns_from_above(row, depth, size));

        its >= code && (its - code).is_multiple_of(size)
    }

    pub fn place(&self, row: usize) -> Rc<Place> {
        let known = self.places.borrow().get(&row).cloned();

        known.unwrap_or_else(|| {
            let place = self.find_place(row);

            self.places.borrow_mut().insert(row, place.clone());

            place
        })
    }

    // A comment and a directive go with what they are over, but for what closes, which they can be the last thing before.
    fn find_place(&self, row: usize) -> Rc<Place> {
        let place = self.place_in_the_tree(row);

        let Some(below) = self.commented(row).map(|below| self.place(below)) else { return place };

        match (&*place, &*below) {
            (Place::Code(_), Place::Code(depth)) if !depth.closes => Rc::new(Place::Code(depth.clone())),
            (Place::Aside(_), Place::Code(depth)) if !depth.closes => Rc::new(Place::Aside(depth.clone())),
            _ => place,
        }
    }

    fn place_in_the_tree(&self, row: usize) -> Rc<Place> {
        let known = self.in_the_tree.borrow().get(&row).cloned();

        known.unwrap_or_else(|| {
            let place = Rc::new(self.find_in_the_tree(row));

            self.in_the_tree.borrow_mut().insert(row, place.clone());

            place
        })
    }

    fn find_in_the_tree(&self, row: usize) -> Place {
        if let Some(place) = self.continued(row) {
            return place;
        }

        let at = self.first(row);
        let ahead = self.text_after(at);
        let is_blank = at == self.end(row);
        let comment = self.comment_around(at).filter(|_| !is_blank);
        let from = comment.as_ref().map_or(at, Node::from);
        let last = self.code_before(from);
        let above = self.first(self.line(last));
        let mut found = self.syntax.captures(self.text, "indents", above, self.right(ahead));

        found.retain(|c| self.is_line_of(c.layer, at));
        self.add_brackets(&mut found, last, at);
        self.add_left_open(&mut found, last, at);
        self.add_left_open_by_templates(&mut found, at);

        let tag = self.tag(&mut found, at);

        end_at_closers(&mut found);
        found.sort_by_key(|c| (c.from, Reverse(c.to)));

        let mut anchors = HashMap::new();

        for c in &mut found {
            if c.name == "anchor" {
                anchors.insert(c.group, (c.from, c.to));
            }

            // A node that takes the line break after it ends before it.
            if is_blank && c.from < c.to && c.to == self.right(at) {
                c.to = at;
            }

            // One that takes the comments after it ends before them.
            if from == at && comment.is_some() && c.from < last && c.to > last && self.code_before(c.to) <= last {
                c.to = last;
            }
        }

        let is_after = is_blank || comment.is_some();
        let goes_on = if is_after { self.goes_on(&found, row, last, from) } else { None };

        if is_blank && goes_on.is_some() && self.continued(self.line(last)).is_some() {
            return Place::Continued { above: self.line(last), levels: 0 };
        }

        let mut opened = HashSet::new();
        let mut opened_twice = HashSet::new();
        let mut wholes = HashMap::new();
        let mut depth = Depth::default();
        let mut is_aside = tag.is_some();
        let mut closed = 0;

        // From the innermost out: the first alignment replaces what is outside it.
        for c in found.iter().rev() {
            let anchor = anchors.get(&c.group).copied();
            let top = self.line(anchor.map_or(c.from, |(from, _)| from));
            let is_left_open = goes_on.as_ref().is_some_and(|it| self.is_left_open(c, it));
            let holds = top < row && c.from <= ahead && (c.to > at || is_left_open);
            // Some closers take the blanks before them, and so does the text of a heredoc.
            let is_first = c.to > at && (c.from == at || self.text_after(c.from) == at);

            if c.name == "opaque" && top < row && c.to > at {
                return Place::Text { opener: top };
            }

            if c.name == "margin"
                && is_first
                && let Some(column) = self.margin(row, c.from, c.to)
            {
                return Place::Margin { column };
            }

            if c.name == "aside" && is_first {
                is_aside = true;
            }

            if is_outdent(c) && is_first {
                depth.closes = true;
                closed = closed.max(if c.name == "outdent.twice" { 2 } else { 1 });
            }

            if c.name == "join.twice" && is_first {
                depth.is_head = true;
            }

            if !holds || depth.aligned.is_some() {
                continue;
            }

            let is_statement = c.from == at && self.is_ended(c.to);
            let is_closed = self.ends_in_its_closer(c.from, c.to);
            let is_bracket = self.is_bracket(c.from);
            let is_whole = is_statement || is_closed || is_bracket;
            // What goes on after the brackets of an `if` isn't in them.
            let from = if is_left_open && is_bracket && is_closed { c.to } else { c.from };
            let opener = Opener { row: top, from, whole: None };

            if is_whole && ["align", "bracket", "indent"].iter().any(|name| c.name.starts_with(name)) {
                wholes.entry(top).or_insert(from);
            }

            if c.name == "indent.always" || c.name == "indent.always.twice" {
                depth.open(opener);
            }

            if c.name == "indent.always.twice" {
                depth.open(opener);
            }

            // Two levels are one more than what opens on its line further in.
            if c.name == "indent.twice" && opened_twice.insert(top) {
                depth.open(opener);
            }

            // What opens on the same line, further in, already says how far to go.
            if opened.contains(&top) && c.name != "align.always" {
                continue;
            }

            // A comment after what opens isn't the first thing in it, and nothing is aligned to it.
            let first = anchor.filter(|(from, to)| *from == c.from || !self.is_a_comment(*from, *to));
            let is_align = c.name == "align" || c.name == "align.always";

            if is_align && let Some((first, _)) = first {
                depth.aligned = Some(Aligned { column: self.columns(first), opener: top });
            } else if is_align || c.name == "indent" || c.name == "indent.twice" {
                self.open(top, &mut opened);
                depth.open(opener);
            }
        }

        depth.ends = tag.and_then(|tag| tag.opener);
        depth.joined = self.joined_to(&found, row);

        for first in self.joined(&depth) {
            let opener = Opener { row: first, from: self.first(first), whole: None };

            if opened.insert(first) {
                depth.open(opener);
            }

            if self.is_head(first) {
                depth.open(opener);
            }
        }

        // Nothing of what a line with nothing yet is in goes on in it.
        for opener in &mut depth.openers {
            opener.whole = wholes.get(&opener.row).copied();

            if is_blank {
                opener.from = opener.whole.unwrap_or(opener.from);
                opener.whole = Some(opener.from);
            }
        }

        // What closes something aligned stays aligned.
        if depth.closes && (depth.levels > 0 || depth.aligned.is_none()) {
            depth.levels -= closed;
        }

        if is_aside { Place::Aside(depth) } else { Place::Code(depth) }
    }

    // The first of the lines that `row` is one with. The last of them can start by closing what another opened.
    fn joined_to(&self, found: &[Capture], row: usize) -> Option<usize> {
        let join = found.iter().find(|c| self.is_join(c, self.text_before(self.start(row))))?;
        let above = self.line(join.from);

        if above + 1 != row {
            return None;
        }

        let opener = self.opened_at(above).unwrap_or(above);

        Some(self.first_joined(above).or(self.first_joined(opener)).unwrap_or(opener))
    }

    // A line that starts with the sign that goes on with the ones above goes three levels in from the first of them, and
    // under the last one that starts with it too, whatever they open.
    fn continued(&self, row: usize) -> Option<Place> {
        let is_continued = |row: usize| row > 0 && self.says("continued.thrice", self.start(row) - 1);
        let levels = if row > 0 && is_continued(row - 1) { 0 } else { 3 };

        is_continued(row).then(|| Place::Continued { above: row - 1, levels })
    }

    // Whether it is what joins the line that ends at `end` to the one below.
    pub(super) fn is_join(&self, c: &Capture, end: usize) -> bool {
        c.name == "join" && c.from < end && end <= c.to
    }

    // A comment goes with what is below it, which can ask this of it.
    fn first_joined(&self, row: usize) -> Option<usize> {
        if self.commented(row).is_some() {
            return None;
        }

        match &*self.place(row) {
            Place::Code(depth) | Place::Aside(depth) => depth.joined,
            _ => None,
        }
    }

    fn is_head(&self, row: usize) -> bool {
        matches!(&*self.place(row), Place::Code(depth) | Place::Aside(depth) if depth.is_head)
    }

    // The first lines of the joined ones that a line is in: its own, and the ones of what it is in.
    fn joined(&self, depth: &Depth) -> Vec<usize> {
        let last = depth.aligned.map(|aligned| aligned.opener);
        let openers = depth.openers.iter().filter_map(|opener| self.first_joined(opener.row));

        depth.joined.into_iter().chain(openers).filter(|&first| last.is_none_or(|last| first > last)).collect()
    }

    // The first column of the text a node is in, which starts the line `row`: the one of the file, or for a text inside
    // of another, the one where its first line starts. What is around it says where that line goes.
    fn margin(&self, row: usize, from: usize, to: usize) -> Option<usize> {
        let mut top = Node::at(self.syntax, from, to)?;

        // A comment can be all of a text inside of it
        while let Some(parent) = top.parent().filter(|it| it.from() == from && it.to() == to) {
            top = parent;
        }

        while let Some(parent) = top.parent() {
            if parent.language() != top.language() {
                let first = self.line(top.from());

                return (first < row).then_some(self.columns(self.first(first)));
            }

            top = parent;
        }

        Some(0)
    }

    fn is_bracket(&self, at: usize) -> bool {
        at < self.text.len() && b"([{".contains(&self.text.byte(at))
    }

    // What the query says of the character at `at`. What it says of only a bracket isn't in what it says around a line
    // further below.
    fn said(&self, at: usize) -> Rc<Vec<Capture<'a>>> {
        let known = self.said.borrow().get(&at).cloned();

        known.unwrap_or_else(|| {
            let said = Rc::new(self.syntax.captures(self.text, "indents", at, self.right(at)));

            self.said.borrow_mut().insert(at, said.clone());

            said
        })
    }

    // Whether what goes from `from` to `to` ends in a closer, which isn't the one of something in it. A body still to
    // come is after the closer.
    pub(super) fn ends_in_its_closer(&self, from: usize, to: usize) -> bool {
        let to = to.min(self.text.len());
        let bracket = self.around(to).next().filter(|node| !node.is_named() && is_closer(node.kind()));
        let said = self.said(self.left(to)).iter().find(|c| is_outdent(c) && c.to == to).map(|c| c.from);
        let Some(closer) = said.or(bracket.map(|node| node.from())) else { return false };
        let Some(around) = self.around(to).find(|node| node.from() < closer) else { return false };
        let is_unfinished = self.pairs(&around).iter().any(|pair| pair.to == to && !pair.is_last);

        around.from() == from && !is_unfinished
    }

    // Whether the line whose text starts at `at` is of a layer.
    fn is_line_of(&self, layer: usize, at: usize) -> bool {
        let row = self.line(at);
        let is_blank = at == self.end(row);

        self.syntax.is_line_of(layer, self.start(row), at) || is_blank && self.syntax.is_line_below_of(layer)
    }

    // The nodes the text that ends at `last` is in, from the innermost out.
    fn around(&self, last: usize) -> impl Iterator<Item = Node> {
        let nodes = if last > 0 { Node::around(self.syntax, self.left(last), last) } else { Vec::new() };

        nodes.into_iter()
    }

    // The line `row` opened a level, and so did the ones where what it starts by leaving was opened: what is below
    // `}, function () {` counts from there once, and so does what is below `elsif a(`. The end of a long string is of
    // the line it started in.
    fn open(&self, row: usize, opened: &mut HashSet<usize>) {
        opened.insert(row);

        let mut before = self.opened_at(row);

        while let Some(row) = before.filter(|row| opened.insert(*row)) {
            before = self.opened_at(row);
        }
    }

    fn opened_at(&self, row: usize) -> Option<usize> {
        match &*self.place_in_the_tree(row) {
            Place::Text { opener } => Some(*opener),
            Place::Code(depth) | Place::Aside(depth) if depth.closes => depth.openers.first().map(|opener| opener.row),
            _ => None,
        }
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

fn end_at_closers(found: &mut [Capture]) {
    let closers: HashMap<usize, usize> = found.iter().filter(|c| c.name == "closer").map(|c| (c.group, c.to)).collect();

    for c in found {
        c.to = closers.get(&c.group).map_or(c.to, |to| c.to.min(*to));
    }
}

fn is_outdent(c: &Capture) -> bool {
    c.name == "outdent" || c.name == "outdent.twice"
}

// A `(`, a `{{-`, a `[|` or a `#{`.
fn is_opener(kind: &str) -> bool {
    kind.ends_with(OPENERS) || is_of_signs(kind) && kind.contains(OPENERS) && !kind.contains(CLOSERS)
}

// A `)`, a `-}}` or a `|]`.
fn is_closer(kind: &str) -> bool {
    is_of_signs(kind) && kind.contains(CLOSERS) && !kind.contains(OPENERS)
}

fn is_of_signs(kind: &str) -> bool {
    kind.chars().all(|c| c.is_ascii_punctuation())
}

fn add(columns: usize, levels: isize, size: usize) -> usize {
    columns.saturating_add_signed(levels * size as isize)
}
