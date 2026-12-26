use ombu::Capture;

use super::{Indents, Place, is_outdent};

// A template is around the text it writes. Among elements, as those of HTML, each of its blocks is one more, and what
// it holds goes one level in. To any other text it is what the `#if` of C is to the code: its tags are aside, and its
// blocks say nothing of how far in a line goes.
pub(super) struct Tag {
    // The line of the tag it ends, or goes on from
    pub(super) opener: Option<usize>,
}

impl Indents<'_> {
    // The tag a line starts with, when it is aside. It takes out of `found` what the blocks say.
    pub(super) fn tag(&self, found: &mut Vec<Capture>, at: usize) -> Option<Tag> {
        if self.syntax.is_among_elements(at) {
            return None;
        }

        let (blocks, mut rest) = self.blocks(std::mem::take(found), at);
        let is_block = blocks.iter().any(|c| c.from == at);
        let ends = rest.iter().any(|c| self.is_end(c, at));
        let is_blank = at == self.end(self.line(at));
        let is_aside = is_block || ends || !self.syntax.is_put_in(at);
        let is_tag = !is_blank && self.syntax.starts_a_tag(at) && is_aside;

        if is_tag {
            rest.retain(|c| !self.is_end(c, at));
        }

        *found = rest;

        let around = blocks.iter().filter(|c| c.name != "anchor" && c.from < at && at < c.to).max_by_key(|c| c.from);
        let opener = around.filter(|_| ends).map(|c| self.line(c.from));

        is_tag.then_some(Tag { opener })
    }

    fn blocks<'c>(&self, found: Vec<Capture<'c>>, at: usize) -> (Vec<Capture<'c>>, Vec<Capture<'c>>) {
        found.into_iter().partition(|c| self.syntax.writes(c.layer, c.from, c.to.max(at)))
    }

    fn is_end(&self, c: &Capture, at: usize) -> bool {
        is_outdent(c) && c.from == at && self.syntax.writes(c.layer, 0, self.text.len())
    }

    // Whether the line starts with a tag that is aside.
    pub(super) fn is_a_tag(&self, row: usize) -> bool {
        self.syntax.starts_a_tag(self.first(row)) && matches!(&*self.place_in_the_tree(row), Place::Aside(_))
    }
}
