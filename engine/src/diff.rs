use std::collections::HashSet;
use std::ops::Range;

use tree_sitter::{Node, Tree, TreeCursor};

struct Child<'t> {
    node: Node<'t>,
    field: Option<u16>,
}

impl Child<'_> {
    // One that has what was edited, or is next to it, can start and end somewhere else.
    fn is(&self, other: &Child, edited: &Range<usize>, untold: &HashSet<u16>) -> bool {
        let (a, b) = (self.node.byte_range(), other.node.byte_range());

        self.node.kind_id() == other.node.kind_id()
            && !untold.contains(&self.node.kind_id())
            && self.field == other.field
            && (a == b || (touches(&a, edited) && touches(&b, edited)))
    }
}

// The stretch out of which two trees of a text have the same nodes, in the same places and under the
// same ones. The old one was moved by the edits, and `edited` goes from the first to the last of them.
// `Tree::changed_ranges` isn't enough: to it, a node that ends somewhere else is the same.
//
// A node of the kinds `untold` has can be another one with no sign of it, so where its parent is new
// it counts as changed.
//
// What a parse reuses is shared by both trees, and it is the same all the way down. So the walk goes
// only through what is new, and through the children of what has it.
pub(crate) fn changed(old: &Tree, new: &Tree, edited: Range<usize>, untold: &HashSet<u16>) -> Range<usize> {
    let roots = (old.root_node(), new.root_node());

    if !(Child { node: roots.0, field: None }).is(&Child { node: roots.1, field: None }, &edited, untold) {
        return 0..roots.0.end_byte().max(roots.1.end_byte()).max(edited.end);
    }

    let mut out = edited.clone();
    let mut pairs = vec![roots];
    let (mut in_old, mut in_new) = (old.walk(), new.walk());

    while let Some((old, new)) = pairs.pop() {
        let was = children(old, &mut in_old);
        let is = children(new, &mut in_new);
        let shorter = was.len().min(is.len());
        let mut first = 0;
        let mut last = 0;

        while first < shorter && was[first].is(&is[first], &edited, untold) {
            first += 1;
        }

        while first + last < shorter && was[was.len() - 1 - last].is(&is[is.len() - 1 - last], &edited, untold) {
            last += 1;
        }

        for child in was[first..was.len() - last].iter().chain(&is[first..is.len() - last]) {
            out.start = out.start.min(child.node.start_byte());
            out.end = out.end.max(child.node.end_byte());
        }

        let before = was[..first].iter().zip(&is[..first]);
        let after = was[was.len() - last..].iter().zip(&is[is.len() - last..]);

        for (a, b) in before.chain(after) {
            let has_more = a.node.child_count() + b.node.child_count() > 0;

            if has_more && a.node.id() != b.node.id() {
                pairs.push((a.node, b.node));
            }
        }
    }

    out
}

fn children<'t>(node: Node<'t>, cursor: &mut TreeCursor<'t>) -> Vec<Child<'t>> {
    let mut out = Vec::new();

    cursor.reset(node);

    let mut more = cursor.goto_first_child();

    while more {
        out.push(Child { node: cursor.node(), field: cursor.field_id().map(|id| id.get()) });
        more = cursor.goto_next_sibling();
    }

    out
}

fn touches(a: &Range<usize>, b: &Range<usize>) -> bool {
    a.start <= b.end && b.start <= a.end
}
