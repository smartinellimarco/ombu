use std::ops::Range;

use ropey::Rope;
use tree_sitter::Node;

use crate::Syntax;
use crate::injections::Injection;
use crate::kept::{Fact, Kept, Side};
use crate::layer::Layer;
use crate::locals::Local;
use crate::text::Text;

impl Syntax {
    // The layers where what was kept of the queries, edit after edit, isn't what they say of the whole
    // tree. It is for tests: here, and of the queries of a language.
    #[doc(hidden)]
    pub fn stale(&self, text: &Rope) -> Vec<&str> {
        let mut out = Vec::new();

        for layer in &self.layers {
            let injections = is_whole::<Injection>(layer, "injections", &layer.injections, text);
            let names = is_whole::<Local>(layer, "locals", &layer.names, text);

            if !injections || !names {
                out.push(layer.name.as_str());
            }
        }

        out
    }

    // What a grammar couldn't read, and which one: the text an error has with no node that made sense of it,
    // and the places where something is missing. A grammar inside of itself reads a piece, as the body
    // of a macro is, and has no more to say than its tokens.
    #[doc(hidden)]
    pub fn unread(&self) -> Vec<(&str, Range<usize>)> {
        let mut out = Vec::new();

        for layer in &self.layers {
            let grammar = layer.language.name();

            if layer.parent.is_some_and(|parent| self.layers[parent].language.name() == grammar) {
                continue;
            }

            for stretch in errors(layer.tree.root_node()) {
                out.push((layer.name.as_str(), stretch));
            }
        }

        out
    }
}

// A tree can be as deep as its text is long, so it isn't walked by a function that calls itself.
fn errors(root: Node) -> Vec<Range<usize>> {
    let mut out = Vec::new();
    let mut todo = vec![root];

    while let Some(node) = todo.pop() {
        if node.is_missing() {
            out.push(node.byte_range());
        }

        if !node.has_error() {
            continue;
        }

        let mut at = node.start_byte();

        for child in node.children(&mut node.walk()) {
            let is_loose = child.child_count() == 0 && !child.is_extra();

            if node.is_error() && !is_loose {
                out.push(at..child.start_byte());
                at = child.end_byte();
            }

            todo.push(child);
        }

        if node.is_error() {
            out.push(at..node.end_byte());
        }
    }

    out
}

// A query over the whole can have more matches open than it is let, and then it is the one that is
// wrong.
fn is_whole<T: Fact>(layer: &Layer, kind: &str, kept: &Kept<T>, text: &Rope) -> bool {
    let Some(query) = layer.language.query(kind) else { return true };
    let whole = Side { tree: &layer.tree, text, stretch: 0..usize::MAX };

    query.is_cut(layer.tree.root_node(), Text { rope: text, put: &[] })
        || Kept::<T>::read(query, &whole).facts() == kept.facts()
}
