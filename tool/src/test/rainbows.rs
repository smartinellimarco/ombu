use std::sync::Arc;

use ombu::{Capture, Node, Syntax};
use ropey::{LineType, Rope};

// The scope a bracket of the rainbows opens or closes is the node right above it, or the bracket itself,
// so its depth is its own. A scope of tags has theirs one node further down, and says so.
pub fn rainbows(text: &Rope, syntax: &Arc<Syntax>) -> Vec<String> {
    let mut wrong = Vec::new();
    let mut scopes: Vec<Capture> = Vec::new();

    for c in syntax.captures(text, "rainbows", 0, text.len()) {
        while scopes.last().is_some_and(|scope| scope.to <= c.from) {
            scopes.pop();
        }

        if c.name == "rainbow.scope" {
            scopes.push(c);
            continue;
        }

        if c.from < c.to && !is_of(syntax, &c, scopes.last()) {
            let line = text.byte_to_line_idx(c.from, LineType::LF) + 1;

            wrong.push(format!("{line} the rainbow of {} is in no scope", text.slice(c.from..c.to)));
        }
    }

    wrong
}

fn is_of(syntax: &Arc<Syntax>, bracket: &Capture, scope: Option<&Capture>) -> bool {
    let mut above = Node::at(syntax, bracket.from, bracket.to).unwrap();

    while let Some(parent) = above.parent().filter(|_| (above.from(), above.to()) == (bracket.from, bracket.to)) {
        above = parent;
    }

    let Some(scope) = scope else { return above.kind() == "ERROR" };
    let has_tags = scope.settings.iter().any(|(key, _)| *key == "rainbow.include-children");
    let is_its_own = (scope.from, scope.to) == (bracket.from, bracket.to);
    let is_above = (scope.from, scope.to) == (above.from(), above.to());

    has_tags || is_its_own || is_above || above.kind() == "ERROR"
}
