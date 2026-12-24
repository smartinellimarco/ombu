use std::sync::Arc;

use ombu::{Capture, Node, Syntax};
use ropey::{LineType, Rope};

// The brackets of the rainbows with no scope, each by its line, from 1.
//
// The scope a bracket opens or closes is the node right above it, or the bracket itself, so its depth is
// its own. A scope of tags has theirs one node further down, and says so.
pub fn loose(text: &Rope, syntax: &Arc<Syntax>) -> Vec<(usize, String)> {
    let mut loose = Vec::new();
    let mut scopes: Vec<Capture> = Vec::new();

    for c in syntax.captures(text, "rainbows", 0, text.len()) {
        while scopes.last().is_some_and(|scope| scope.to <= c.from) {
            scopes.pop();
        }

        if c.name == "rainbow.scope" {
            scopes.push(c);
            continue;
        }

        if c.from == c.to {
            continue;
        }

        let above = above(syntax, &c);

        if !is_of(&above, &c, scopes.last()) {
            let line = text.byte_to_line_idx(c.from, LineType::LF) + 1;
            let bracket = text.slice(c.from..c.to);

            loose.push((line, format!("the {bracket} of {} is in no scope of {}", above.kind(), above.language())));
        }
    }

    loose
}

fn above(syntax: &Arc<Syntax>, bracket: &Capture) -> Node {
    let mut above = Node::at(syntax, bracket.from, bracket.to).unwrap();

    while let Some(parent) = above.parent().filter(|_| (above.from(), above.to()) == (bracket.from, bracket.to)) {
        above = parent;
    }

    above
}

fn is_of(above: &Node, bracket: &Capture, scope: Option<&Capture>) -> bool {
    let Some(scope) = scope else { return above.kind() == "ERROR" };
    let has_tags = scope.settings.iter().any(|(key, _)| *key == "rainbow.include-children");
    let is_at_its_end = scope.from == bracket.from || scope.to == bracket.to;
    let is_above = (scope.from, scope.to) == (above.from(), above.to());

    has_tags || is_at_its_end || is_above || above.kind() == "ERROR"
}
