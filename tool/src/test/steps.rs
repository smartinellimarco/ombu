use std::sync::Arc;

use anyhow::Result;
use ombu::{Node, Syntax};
use ropey::Rope;

use crate::library::Library;

const STEPS: &[&str] = &["anonymous_node", "field_definition", "grouping", "list", "named_node"];

// A step with no capture only tries the first child it matches. One of an error that is right before another needs a
// capture to try them all, since the parser leaves there as many as it read.
pub fn steps(library: &Library, query: &str) -> Result<Vec<String>> {
    let text = Rope::from_str(query);
    let syntax = Arc::new(library.parse(&text, "tsq", &Syntax::default())?);
    let mut wrong = Vec::new();

    for root in Node::around(&syntax, 0, text.len()) {
        in_errors(&text, &root, &mut wrong);
    }

    Ok(wrong)
}

fn in_errors(text: &Rope, node: &Node, wrong: &mut Vec<String>) {
    let children = node.own_children();

    if children.get(1).is_some_and(|name| text.slice(name.from()..name.to()) == "ERROR") {
        for (i, step) in children.iter().enumerate() {
            let is_first = children[i - i.min(1)].kind() != ".";
            let is_before = children.get(i + 1).is_some_and(|next| next.kind() == ".");
            let is_last = children.get(i + 2).is_none_or(|next| next.kind() == ")");

            if STEPS.contains(&step.kind()) && is_first && is_before && !is_last && !has(step, "capture") {
                wrong.push(text.slice(step.from()..step.to()).to_string());
            }
        }
    }

    for child in &children {
        in_errors(text, child, wrong);
    }
}

fn has(node: &Node, kind: &str) -> bool {
    node.own_children().iter().any(|child| child.kind() == kind || has(child, kind))
}
