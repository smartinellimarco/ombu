use std::sync::Arc;

use tree_sitter::ffi::TSNode;

use crate::syntax::Syntax;

// A node of a syntax, which it keeps alive.
#[derive(Clone)]
pub struct Node {
    syntax: Arc<Syntax>,
    layer: usize,
    raw: TSNode,
}

// A tree doesn't change once it is parsed, and a syntax that moves is another one.
unsafe impl Send for Node {}

impl Node {
    // The smallest node over a range, in the deepest layer that holds it whole.
    pub fn at(syntax: &Arc<Syntax>, from: usize, to: usize) -> Option<Node> {
        let holds = |&i: &usize| syntax.layers[i].holds(from, to);
        let layer = (0..syntax.layers.len()).filter(holds).max_by_key(|&i| syntax.layers[i].depth)?;

        Some(syntax.smallest(layer, from, to))
    }

    // The nodes over a range, from the innermost out, in the layer it is in and in the ones that layer is in. The root of
    // a layer can go over more than the range, as the one of the text of many comments does.
    pub fn around(syntax: &Arc<Syntax>, from: usize, to: usize) -> Vec<Node> {
        let mut nodes = Vec::new();
        let mut inner = Node::at(syntax, from, to);

        while let Some(node) = inner {
            nodes.extend(node.with_own_parents());
            inner = syntax.layers[node.layer].parent.map(|above| syntax.smallest(above, from, to));
        }

        nodes
    }

    // The smallest node over a range in each layer that goes over it, also between the pieces of one.
    pub fn in_each_layer(syntax: &Arc<Syntax>, from: usize, to: usize) -> Vec<Node> {
        let mut nodes = Vec::new();

        for (layer, it) in syntax.layers.iter().enumerate() {
            let root = it.tree.root_node();

            if root.start_byte() > from || to > root.end_byte() {
                continue;
            }

            if let Some(node) = root.descendant_for_byte_range(from, to) {
                nodes.push(Node { syntax: syntax.clone(), layer, raw: node.into_raw() });
            }
        }

        nodes
    }

    pub fn kind(&self) -> &str {
        self.node().kind()
    }

    pub fn from(&self) -> usize {
        self.node().start_byte()
    }

    pub fn to(&self) -> usize {
        self.node().end_byte()
    }

    pub fn is_named(&self) -> bool {
        self.node().is_named()
    }

    // One that can be anywhere, as a comment.
    pub fn is_extra(&self) -> bool {
        self.node().is_extra()
    }

    pub fn language(&self) -> &str {
        &self.syntax.layers[self.layer].name
    }

    pub fn layer(&self) -> usize {
        self.layer
    }

    // Whether its language has a kind of query.
    pub fn has_query(&self, kind: &str) -> bool {
        self.syntax.layers[self.layer].language.query(kind).is_some()
    }

    pub fn parent(&self) -> Option<Node> {
        if let Some(parent) = self.node().parent() {
            return Some(self.with(self.layer, parent));
        }

        self.syntax.host(self.layer)
    }

    // It and the ones of its layer that it is in, from the innermost out. A parent is looked for from the root down, so
    // one by one they take the square of how deep it is.
    pub fn with_own_parents(&self) -> Vec<Node> {
        let node = self.node();
        let mut nodes = Vec::new();
        let mut at = self.syntax.layers[self.layer].tree.root_node();

        while at != node {
            nodes.push(self.with(self.layer, at));

            let Some(child) = at.child_with_descendant(node) else { break };

            at = child;
        }

        nodes.push(self.with(self.layer, node));
        nodes.reverse();

        nodes
    }

    // The ones of its own layer.
    pub fn own_children(&self) -> Vec<Node> {
        let node = self.node();

        node.children(&mut node.walk()).map(|child| self.with(self.layer, child)).collect()
    }

    // Its own, and the roots of the layers that are in it.
    pub fn children(&self) -> Vec<Node> {
        let mut out = self.own_children();

        for (i, layer) in self.syntax.layers.iter().enumerate() {
            if layer.parent != Some(self.layer)
                || !(self.from()..=self.to()).contains(&layer.tree.root_node().start_byte())
            {
                continue;
            }

            if self.syntax.host(i).as_ref() == Some(self) {
                out.push(self.with(i, layer.tree.root_node()));
            }
        }

        out
    }

    pub fn next(&self) -> Option<Node> {
        Some(self.with(self.layer, self.node().next_sibling()?))
    }

    pub fn prev(&self) -> Option<Node> {
        Some(self.with(self.layer, self.node().prev_sibling()?))
    }

    fn with(&self, layer: usize, node: tree_sitter::Node) -> Node {
        Node { syntax: self.syntax.clone(), layer, raw: node.into_raw() }
    }

    fn node(&self) -> tree_sitter::Node<'_> {
        unsafe { tree_sitter::Node::from_raw(self.raw) }
    }
}

impl PartialEq for Node {
    fn eq(&self, other: &Node) -> bool {
        self.layer == other.layer && self.node() == other.node()
    }
}

impl Syntax {
    // The node a layer hangs from: the smallest one of the layer above over all it spans.
    fn host(self: &Arc<Syntax>, layer: usize) -> Option<Node> {
        let parent = self.layers[layer].parent?;
        let span = self.layers[layer].tree.root_node().byte_range();

        Some(self.smallest(parent, span.start, span.end))
    }

    // The smallest node of a layer over a range.
    fn smallest(self: &Arc<Syntax>, layer: usize, from: usize, to: usize) -> Node {
        let root = self.layers[layer].tree.root_node();
        let node = root.descendant_for_byte_range(from, to).unwrap_or(root);

        Node { syntax: self.clone(), layer, raw: node.into_raw() }
    }
}
