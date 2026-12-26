use std::collections::HashMap;

use ombu::{Capture, Node};
use ropey::LineType;

use super::{CLOSERS, Indents, OPENERS, is_closer, is_of_signs, is_opener};

// What code still being written leaves open, and so what a line below it is in: a call with no `)` yet, an `if` with
// no body, the `while` of a template. The parser says it in two ways: it makes up what is
// missing, of no width, or when it can't, it leaves an error with the pieces of what it couldn't end.

// What ended above a line and goes on in it: from where to where, and the group of the capture that said so, whose
// others can start further in. An error can cut what the line is in.
pub(super) struct GoesOn {
    from: usize,
    to: usize,
    group: Option<usize>,
    is_error: bool,
    waits: bool,
}

// The same, as the parser says it. It can wait for a node that the parser made up, which is still to be written below.
struct Unfinished {
    from: usize,
    to: usize,
    waits: bool,
}

struct Bracket {
    layer: usize,
    from: usize,
    closer: Option<usize>,
    kind: String,
}

// What a line ends in to go on below, when no token is made of it.
const MARKS: &[&str] = &["\\", "`"];

impl Indents<'_> {
    // What the query says with an `opener` starts at it, and in an error counts while nothing closes it. A bracket of one
    // the query says nothing of is an `indent`.
    pub(super) fn add_left_open(&self, found: &mut Vec<Capture>, last: usize, at: usize) {
        let errors: Vec<Node> =
            self.around(last).filter(|node| is_error(node) && self.is_line_of(node.layer(), at)).collect();

        for error in &errors {
            self.drop_what_a_brace_has(found, error, at);
        }

        let brackets: Vec<Bracket> = errors.iter().flat_map(|error| self.brackets(error, at)).collect();
        let openers: HashMap<usize, usize> =
            found.iter().filter(|c| c.name == "opener").map(|c| (c.group, c.from)).collect();
        let heads: Vec<usize> = brackets.iter().filter_map(|it| self.head_of(it.from)).collect();
        let is_closed =
            |from: usize| heads.contains(&from) || brackets.iter().any(|it| it.from == from && it.closer.is_some());

        found.retain(|c| openers.get(&c.group).is_none_or(|opener| !is_closed(*opener)));

        for c in found.iter_mut().filter(|c| c.name != "anchor") {
            c.from = openers.get(&c.group).map_or(c.from, |opener| c.from.max(*opener));
        }

        let mut add = |name, from, layer| {
            found.push(Capture { name, from, to: at + 1, group: 0, layer, settings: Vec::new() });
        };
        let mut closed = None;

        for bracket in brackets.iter().filter(|it| it.closer.is_none() && !self.says("opener", it.from)) {
            add("indent", bracket.from, bracket.layer);
            closed = closed.or(errors.iter().find(|error| self.closes_at(error, at)));
        }

        if let Some(error) = closed {
            add("outdent", at, error.layer());
        }
    }

    // The body that an `if (a)` or an `else` was waiting for is the `{` after it.
    fn drop_what_a_brace_has(&self, found: &mut Vec<Capture>, error: &Node, at: usize) {
        let is_open_brace = |it: &&Bracket| it.kind.ends_with('{') && it.closer.is_none();
        let braces: Vec<usize> = self.brackets(error, at).iter().filter(is_open_brace).map(|it| it.from).collect();
        let waits = |c: &Capture| c.from >= error.from() && braces.contains(&self.text_after(c.to));
        let waiting: Vec<usize> = found.iter().filter(|c| c.name == "extend" && waits(c)).map(|c| c.group).collect();

        found.retain(|c| !waiting.contains(&c.group));
    }

    // The code of a template is in pieces, and what is open in the last one above is around what comes after it,
    // whatever its language.
    pub(super) fn add_left_open_by_templates<'c>(&'c self, found: &mut Vec<Capture<'c>>, at: usize) {
        for end in self.syntax.ends_before(self.start(self.line(at)), at) {
            let open = self.left_open_by_a_template(self.code_before(end));
            let groups = found.iter().map(|c| c.group + 1).max().unwrap_or(0);

            found.retain(|c| !open.iter().any(|it| (it.from, &it.name) == (c.from, &c.name)));
            found.extend(open.into_iter().map(|c| Capture { group: groups + c.group, ..c }));
        }
    }

    fn left_open_by_a_template(&self, end: usize) -> Vec<Capture<'_>> {
        let row = self.line(end);
        let code = Node::at(self.syntax, self.left(end), end).map_or(Vec::new(), |node| node.with_own_parents());
        let whole = code.iter().take_while(|node| node.to() <= self.right(end)).last();
        let within = whole.map_or(end..end, |node| node.from()..node.to().max(end + 1));
        let mut found = self.syntax.captures(self.text, "indents", self.first(row), end);

        found.retain(|c| within.start <= c.from && c.to <= within.end);
        self.add_brackets(&mut found, end, end);
        self.add_left_open(&mut found, end, end);

        let goes_on = self.goes_on(&found, row + 1, end, within.end);

        found.retain(|c| c.name == "anchor" || goes_on.as_ref().is_some_and(|it| it.holds(c) && c.to >= it.to));

        for c in found.iter_mut().filter(|c| c.name != "anchor") {
            c.to = usize::MAX;
        }

        found
    }

    // What ended above goes on in a line when it is unfinished, or when it extends: to the line right under it, or to
    // one deeper than it.
    pub(super) fn goes_on(&self, found: &[Capture], row: usize, last: usize, at: usize) -> Option<GoesOn> {
        let is_error = self.around(last).any(|node| is_error(&node));
        let is_joined = found.iter().any(|c| self.is_join(c, self.text_before(at)));
        let unfinished = self.unfinished(last, at, is_joined);
        let above = self.line(self.text_before(at));
        let mut ended = false;

        for c in found.iter().rev() {
            if c.to < last || c.to > at {
                continue;
            }

            if c.name == "extend.prevent-once" && !is_joined {
                ended = true;
            }

            if c.name != "extend" {
                continue;
            }

            if ended {
                ended = false;
                continue;
            }

            let anchor = found.iter().find(|it| it.name == "anchor" && it.group == c.group);
            let from = anchor.map_or(c.from, |anchor| anchor.from.min(c.from));
            let is_under = at == self.end(row) && above + 1 == row;

            if self.is_deeper(from, at) || is_under && self.has_comment(from, last, above) {
                let from = unfinished.as_ref().map_or(from, |it| it.from.max(from));
                let waits = unfinished.is_some_and(|it| it.waits);

                return Some(GoesOn { from, to: last, group: Some(c.group), is_error, waits });
            }
        }

        // `a; \` ends the `a`, and what it is in goes on.
        if unfinished.is_none() && !is_joined && self.is_ended(last) && self.ends_in_a_mark(last, at) {
            return Some(GoesOn { from: last, to: last + 1, group: None, is_error, waits: false });
        }

        unfinished.map(|Unfinished { from, to, waits }| GoesOn { from, to, group: None, is_error, waits })
    }

    pub(super) fn is_ended(&self, last: usize) -> bool {
        last > 0 && b";{}".contains(&self.text.byte(last - 1))
    }

    // A `\` can be of the text it is after, with the line break.
    fn ends_in_a_mark(&self, last: usize, at: usize) -> bool {
        let takes_the_break = self.around(last).next().is_some_and(|node| node.to() > last);
        let slashes = self.text.chars_at(last).reversed().take_while(|c| *c == '\\').count();
        let mark = if takes_the_break { last - slashes } else { last };

        self.is_mark(mark, self.text_before(at))
    }

    fn is_deeper(&self, from: usize, at: usize) -> bool {
        self.columns(at) > self.columns(self.first(self.line(from)))
    }

    // Whether the line `above`, where there is only a comment when the code ended before it, is of what starts at `from`.
    fn has_comment(&self, from: usize, last: usize, above: usize) -> bool {
        above == self.line(last) || self.is_deeper(from, self.first(above))
    }

    // From where to where goes what the text that ends at `last` left open. A line break typed there pushes a closer of
    // no width to `at`. The mark at the end of a line leaves open all it ends, unless the query says that it joins it.
    fn unfinished(&self, last: usize, at: usize, is_joined: bool) -> Option<Unfinished> {
        let above = self.line(self.text_before(at));

        if !self.is_ended(last) && !is_joined && self.ends_in_a_mark(last, at) {
            return Some(Unfinished { from: last, to: last, waits: false });
        }

        for node in self.around(last) {
            let brackets = if is_error(&node) { self.brackets(&node, at) } else { Vec::new() };

            if let Some(opener) = brackets.iter().rfind(|it| it.closer.is_none()) {
                return Some(Unfinished { from: opener.from, to: last, waits: false });
            }

            let mut children = node.own_children();

            if let Some(closer) = children.pop()
                && closer.from() == closer.to()
                && !is_error(&closer)
                && closer.to() <= self.right(at)
            {
                let opener = children.iter().rfind(|it| is_closer(closer.kind()) && is_opener(it.kind()));
                let from = opener.unwrap_or(&node).from();
                let is_blank = at == self.end(self.line(at));
                let is_in = if is_blank { self.has_comment(from, last, above) } else { self.is_deeper(from, at) };

                // A block that is one by its columns has no comment that isn't deeper.
                if !is_in && is_of_signs(closer.kind()) && opener.is_none_or(|it| it.from() == it.to()) {
                    continue;
                }

                return Some(Unfinished { from, to: closer.to().min(at), waits: opener.is_none() });
            }
        }

        None
    }

    // Whether what a capture is of, which ended above, is around the line too.
    pub(super) fn is_left_open(&self, c: &Capture, goes_on: &GoesOn) -> bool {
        let is_cut = goes_on.is_error && self.is_cut(c, goes_on.to);
        // Its lines were in a column, and it closed.
        let is_list = c.name.starts_with("align") && goes_on.group != Some(c.group);
        let is_whole = is_list || goes_on.group.is_none() && self.is_between_brackets(c);

        let is_closed = self.ends_in_its_closer(c.from, c.to);

        goes_on.holds(c) && (c.to >= goes_on.to && !(is_whole && is_closed) || is_cut && !is_closed)
    }

    // An error cuts the `a.b` of `a` and `.b(function () {` below, but nothing in brackets that closed.
    fn is_cut(&self, c: &Capture, last: usize) -> bool {
        let line = self.first(self.line(last));
        let is_closer = |it: Node| c.to <= it.from() && it.from() < it.to() && is_closer(it.kind());

        if c.from >= line || c.to <= line || c.to > last {
            return false;
        }

        let holds = |from: usize, closer: usize| from < c.from && c.to <= closer;
        let is_head = |it: &Bracket| self.head_of(it.from).is_some_and(|head| holds(head, it.from));
        let is_in = |it: Bracket| is_head(&it) || it.closer.is_some_and(|closer| holds(it.from, closer));
        let is_closed = |node: Node| is_error(&node) && self.brackets(&node, last).into_iter().any(is_in);

        !self.around(c.to).any(|node| node.own_children().pop().is_some_and(is_closer) || is_closed(node))
    }

    // Where the `if` starts that the query says a `{` closes, as a bracket closes another.
    fn head_of(&self, brace: usize) -> Option<usize> {
        let said = self.said(brace);
        let closer = said.iter().find(|c| c.name == "closer" && c.from == brace)?;

        said.iter().find(|c| c.name == "opener" && c.group == closer.group).map(|c| c.from)
    }

    // `(a)`, and `$(a)` too.
    fn is_between_brackets(&self, c: &Capture) -> bool {
        let text = self.text.slice(c.from..c.to.min(self.text.len())).to_string();
        let brackets = text.trim_end().trim_start_matches(|c: char| c.is_ascii_punctuation() && !OPENERS.contains(&c));
        let opener = OPENERS.iter().position(|bracket| brackets.starts_with(*bracket));

        opener.is_some_and(|i| brackets.ends_with(CLOSERS[i]))
    }

    // The brackets an error has loose up to `at`.
    fn brackets(&self, error: &Node, at: usize) -> Vec<Bracket> {
        let pieces = self.pieces(error, at);
        let mut brackets: Vec<Bracket> = Vec::new();

        for (i, (from, said)) in pieces.iter().enumerate() {
            if is_opener(said) || said == "<" && waits_for_more(&pieces[i..]) {
                brackets.push(Bracket { layer: error.layer(), from: *from, closer: None, kind: said.clone() });
                continue;
            }

            let closed = brackets.iter().rposition(|it| it.closer.is_none() && is_pair(&it.kind, said));

            // What opened after it and didn't close ends with it.
            for bracket in brackets.iter_mut().skip(closed.unwrap_or(usize::MAX)) {
                bracket.closer.get_or_insert(*from);
            }
        }

        brackets
    }

    fn closes_at(&self, error: &Node, at: usize) -> bool {
        self.pieces(error, at + 1).pop().is_some_and(|(from, said)| from == at && is_closer(&said))
    }

    // What an error has up to `at`: its children, and each character no token was made of. The parser can end one and
    // start another right after it.
    fn pieces(&self, error: &Node, at: usize) -> Vec<(usize, String)> {
        let above = error.prev().filter(is_error);
        let mut pieces = above.map_or(Vec::new(), |above| self.pieces(&above, at));
        let mut from = error.from();

        for child in error.own_children().iter().take_while(|child| child.from() < at) {
            pieces.extend(self.characters(from, child.from()));
            pieces.push((child.from(), innermost(child).kind().to_string()));
            from = child.to();
        }

        pieces.extend(self.characters(from, error.to().min(at)));

        pieces
    }

    fn characters(&self, from: usize, to: usize) -> impl Iterator<Item = (usize, String)> {
        let text = self.text.slice(from..to.max(from));

        text.char_indices().filter(|(_, c)| !c.is_whitespace()).map(move |(i, c)| (from + i, c.to_string()))
    }

    // The line right below the comments that `row` starts with, if there is only them up to it. A comment further in than
    // what is below is of what it is in.
    pub(super) fn commented(&self, row: usize) -> Option<usize> {
        let mut below = row;

        while below < self.text.len_lines(LineType::LF) {
            let at = self.first(below);
            let Some(comment) = self.beside(self.right(at)).find(|node| node.from() == at) else {
                break;
            };

            if self.is_mark(comment.from(), comment.to()) || self.joins(comment.from(), comment.to()) {
                break;
            }

            if !self.ends_its_line(&comment) {
                return None;
            }

            below = self.line(self.text_before(comment.to())) + 1;
        }

        let is_text = below < self.text.len_lines(LineType::LF) && self.first(below) < self.end(below);
        let is_of_it = |below: &usize| is_text && self.columns(self.first(*below)) >= self.columns(self.first(row));

        Some(below).filter(|below| *below > row && is_of_it(below))
    }

    // Whether a line is a comment that goes on from the one at the end of the code above it, and so further in than it.
    pub(super) fn is_rest_of_a_comment(&self, row: usize) -> bool {
        let at = self.first(row);
        let mut above = row;

        while above > 0 && self.is_comment(self.first(above)) {
            above -= 1;
        }

        let (code, end) = (self.first(above), self.end(above));
        let is_after_code = |node: Node| node.from() > code;

        above < row && code < end && self.columns(at) > self.columns(code) && self.beside(end).any(is_after_code)
    }

    // Whether there is only a comment from `at` on: the `&` a line of Fortran goes on with has code after it.
    pub(super) fn is_comment(&self, at: usize) -> bool {
        self.beside(self.right(at)).any(|node| node.from() == at && self.ends_its_line(&node))
    }

    // Whether what is before `to` on its line is only comments.
    pub(super) fn is_first(&self, to: usize) -> bool {
        let mut at = self.first(self.line(to));

        while at < to {
            let Some(comment) = self.beside(self.right(at)).find(|node| node.from() == at) else {
                return false;
            };

            at = self.text_after(comment.to());
        }

        at == to
    }

    // What comes after an `#else` can be all of a comment, code or not.
    pub(super) fn comment_around(&self, at: usize) -> Option<Node> {
        self.beside(self.right(at)).find(|node| node.from() < at || self.ends_its_line(node))
    }

    // What is of nothing around it where the text ends at `last`: a comment, or the `\` a line ends in. A branch of an
    // `#if` is of no node either, but it has a layer of the same language, and its code goes as any other.
    fn beside(&self, last: usize) -> impl Iterator<Item = Node> {
        let around: Vec<Node> = self.around(last).collect();
        let mut beside = Vec::new();

        for (i, node) in around.iter().enumerate() {
            let injected = around[..i].iter().rfind(|it| it.layer() != node.layer());
            let is_code = injected.is_some_and(|it| it.language() == node.language());

            if node.is_extra() && !is_error(node) && !is_code {
                beside.push(node.clone());
            }
        }

        beside.into_iter()
    }

    fn ends_its_line(&self, node: &Node) -> bool {
        let last = self.text_before(node.to());

        self.text_after(last) >= self.end(self.line(last))
    }

    pub(super) fn is_a_comment(&self, from: usize, to: usize) -> bool {
        self.beside(self.right(from)).any(|node| (node.from(), node.to()) == (from, to))
    }

    // Whether a comment is right below another one, which can be at the end of a line of code, and in its column: it goes
    // on from it.
    pub fn is_under_a_comment(&self, row: usize) -> bool {
        let at = self.first(row);

        if row == 0 || !self.is_comment(at) {
            return false;
        }

        let above = self.start(row - 1);
        let is_above = |node: Node| node.from() >= above && self.columns(node.from()) == self.columns(at);

        self.beside(self.end(row - 1)).any(is_above)
    }

    // Where the code above `at` ends: the comments after it, and the mark of a line that goes on below, are in no node
    // it left open.
    pub(super) fn code_before(&self, at: usize) -> usize {
        let last = self.text_before(at);
        let ends = |node: &Node| node.from() < last && self.text_before(node.to()) == last;

        if let Some(node) = self.beside(last).find(ends) {
            return self.code_before(node.from());
        }

        let Some(node) = self.around(last).next() else {
            return last;
        };

        // The closer of a string can be the same sign.
        if node.is_named() && self.is_mark(node.from(), last) {
            return self.code_before(node.from());
        }

        let before = node.own_children().into_iter().rfind(|it| it.from() < last);

        before
            .filter(|node| is_error(node) || self.is_mark(node.to(), last))
            .map_or(last, |node| self.text_before(node.to()))
    }

    fn joins(&self, from: usize, to: usize) -> bool {
        self.syntax.captures(self.text, "indents", from, to).iter().any(|c| c.name == "join")
    }

    // Each line of a few can have only its mark.
    fn is_mark(&self, from: usize, to: usize) -> bool {
        let text = self.text.slice(from.min(to)..to).to_string();

        !text.trim().is_empty() && text.split_whitespace().all(|it| MARKS.contains(&it))
    }
}

impl GoesOn {
    fn holds(&self, c: &Capture) -> bool {
        c.from <= self.from || self.group == Some(c.group) || self.waits && c.from == c.to
    }
}

fn is_pair(opener: &str, closer: &str) -> bool {
    is_closer(closer) && OPENERS.iter().zip(CLOSERS).any(|(a, b)| opener.contains(*a) && closer.contains(*b))
}

// Some grammars have a node for the bracket alone.
fn innermost(node: &Node) -> Node {
    match node.own_children().as_slice() {
        [only] if (only.from(), only.to()) == (node.from(), node.to()) => innermost(only),
        _ => node.clone(),
    }
}

// Whether a `<` is a bracket, as in `Map<` and `Map<A,`, and not a sign: there is only a list after it, which goes on.
fn waits_for_more(pieces: &[(usize, String)]) -> bool {
    let is_in_a_list = |said: &str| said == "," || said.chars().all(|c| c.is_alphanumeric() || c == '_');

    pieces[1..].iter().all(|(_, said)| is_in_a_list(said))
        && pieces.last().is_some_and(|(_, said)| [",", "<"].contains(&said.as_str()))
}

pub(super) fn is_error(node: &Node) -> bool {
    node.kind() == "ERROR"
}
