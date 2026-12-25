use std::cell::RefCell;
use std::collections::HashMap;
use std::ops::Range;

use tree_sitter::Node;

// The parents of the nodes of a tree that touch a range. A node doesn't know its own, which is looked for from the root
// down: the way to `inner`, the smallest one over the range, is walked once, and the ones in it are looked for from it.
pub(crate) struct Parents<'t> {
    root: Node<'t>,
    inner: Node<'t>,
    known: RefCell<HashMap<usize, Node<'t>>>,
}

impl<'t> Parents<'t> {
    pub(crate) fn new(root: Node<'t>, range: Range<usize>) -> Self {
        let inner = root.descendant_for_byte_range(range.start, range.end).unwrap_or(root);
        let parents = Parents { root, inner, known: RefCell::default() };

        parents.walk(root, inner);

        parents
    }

    pub(crate) fn of(&self, node: Node<'t>) -> Option<Node<'t>> {
        let known = self.known.borrow().get(&node.id()).copied();

        known.or_else(|| self.walk(self.inner, node)).or_else(|| self.walk(self.root, node))
    }

    // The ones it is in, from the innermost out.
    pub(crate) fn around(&self, node: Node<'t>) -> impl Iterator<Item = Node<'t>> {
        std::iter::successors(self.of(node), |above| self.of(*above))
    }

    fn walk(&self, from: Node<'t>, to: Node<'t>) -> Option<Node<'t>> {
        let mut parent = None;
        let mut at = from;

        while at != to {
            let child = at.child_with_descendant(to)?;

            self.known.borrow_mut().insert(child.id(), at);
            parent = Some(at);
            at = child;
        }

        parent
    }
}
