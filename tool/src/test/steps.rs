use std::sync::Arc;

use anyhow::Result;
use ombu::{Node, Syntax};
use ropey::Rope;

use crate::library::Library;

// How many captures a step can have: tree-sitter leaves the rest out and says nothing.
const MOST_CAPTURES: usize = 3;
const STEPS: &[&str] = &["anonymous_node", "field_definition", "grouping", "list", "named_node"];

// What tree-sitter doesn't find in an error, as the query is written.
pub fn steps(library: &Library, query: &str) -> Result<Vec<String>> {
    let text = Rope::from_str(query);
    let syntax = Arc::new(library.parse(&text, "tsq", &Syntax::default())?);
    let mut wrong = Vec::new();

    for root in Node::around(&syntax, 0, text.len()) {
        beside_errors(&text, &root, &mut wrong);
        in_errors(&text, &root, &mut wrong);
        captures(&text, &root, 0, &mut wrong);
    }

    Ok(wrong)
}

// It doesn't look for siblings that have no parent in the pattern when theirs is an error, and what is beside an error
// can be in another one.
fn beside_errors(text: &Rope, root: &Node, wrong: &mut Vec<String>) {
    for pattern in root.own_children() {
        let steps: Vec<Node> = pattern.own_children().into_iter().filter(|it| STEPS.contains(&it.kind())).collect();

        if pattern.kind() == "grouping" && steps.len() > 1 && steps.iter().any(|step| is_an_error(text, step)) {
            wrong.push(format!("{} is beside an error, and has no parent", said(text, &steps[0])));
        }
    }
}

// A step with no capture only tries the first child it matches. One of an error that is right before another needs a
// capture to try them all, since the parser leaves there as many as it read.
fn in_errors(text: &Rope, node: &Node, wrong: &mut Vec<String>) {
    let children = node.own_children();

    if is_an_error(text, node) {
        for (i, step) in children.iter().enumerate() {
            let is_first = children[i - i.min(1)].kind() != ".";
            let is_before = children.get(i + 1).is_some_and(|next| next.kind() == ".");
            let is_last = children.get(i + 2).is_none_or(|next| next.kind() == ")");

            if STEPS.contains(&step.kind()) && is_first && is_before && !is_last && !has(step, "capture") {
                wrong.push(format!("{} is before a step in an error, and has no capture", said(text, step)));
            }
        }
    }

    for child in &children {
        in_errors(text, child, wrong);
    }
}

// The captures of a list are of each of its steps too.
fn captures(text: &Rope, node: &Node, above: usize, wrong: &mut Vec<String>) {
    let children = node.own_children();
    let count = above + children.iter().filter(|child| child.kind() == "capture").count();

    if count > MOST_CAPTURES {
        wrong.push(format!("{} has more than {MOST_CAPTURES} captures", said(text, node)));
    }

    for child in &children {
        captures(text, child, if node.kind() == "list" { count } else { 0 }, wrong);
    }
}

fn is_an_error(text: &Rope, step: &Node) -> bool {
    step.own_children().get(1).is_some_and(|name| said(text, name) == "ERROR")
}

fn said(text: &Rope, node: &Node) -> String {
    text.slice(node.from()..node.to()).to_string()
}

fn has(node: &Node, kind: &str) -> bool {
    node.own_children().iter().any(|child| child.kind() == kind || has(child, kind))
}
