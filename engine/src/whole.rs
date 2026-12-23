use ropey::Rope;

use crate::Syntax;
use crate::injections::Injection;
use crate::kept::{Fact, Kept, Side};
use crate::layer::Layer;
use crate::locals::Local;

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
}

// A query over the whole can have more matches open than it is let, and then it is the one that is
// wrong.
fn is_whole<T: Fact>(layer: &Layer, kind: &str, kept: &Kept<T>, text: &Rope) -> bool {
    let Some(query) = layer.language.query(kind) else { return true };
    let whole = Side { tree: &layer.tree, text, stretch: 0..usize::MAX };

    query.is_cut(layer.tree.root_node(), text) || Kept::<T>::read(query, &whole).facts() == kept.facts()
}
