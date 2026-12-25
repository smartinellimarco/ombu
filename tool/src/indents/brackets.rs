use std::rc::Rc;

use ombu::{Capture, Node};

use super::{Indents, OPENERS, is_closer, is_outdent};

// A node: its layer, from where to where it goes, and its kind.
pub(super) type Key = (usize, usize, usize, String);

// The brackets right in a node: where they open, where the closer starts and where they end. The parser makes a closer
// of no width up, and there is none where the text of the node can end without it.
pub(super) struct Pair {
    opener: usize,
    closer: Option<usize>,
    to: usize,
}

impl Indents<'_> {
    // A bracket opens a level up to its closer, unless the query says something of it or of the node it is in. What is
    // aligned in brackets says where its closer goes too.
    pub(super) fn add_brackets(&self, found: &mut Vec<Capture>, last: usize, at: usize) {
        let mut added = Vec::new();

        for node in self.around(last) {
            if node.kind() == "ERROR" || !node.has_query("indents") || !self.is_line_of(node.layer(), at) {
                continue;
            }

            let opens = |c: &Capture| c.name.starts_with("indent") && is_of(c, &node) && !self.goes_in(found, c);
            let is_level = found.iter().any(opens);
            let is_aligned = found.iter().any(|c| c.name.starts_with("align") && is_of(c, &node));

            for pair in self.pairs(&node).iter() {
                let holds = if pair.closer.is_some() { pair.to > at } else { pair.to >= last };

                if is_aligned || !holds || self.says("opener", pair.opener) {
                    continue;
                }

                if !is_level {
                    added.push(("indent", pair.opener, pair.to));
                }

                if let Some(closer) = pair.closer
                    && !found.iter().any(|c| is_outdent(c) && c.from == closer)
                {
                    added.push(("outdent", closer, pair.to));
                }
            }
        }

        for (name, from, to) in added {
            found.push(Capture { name, from, to, group: 0, layer: 0, settings: Vec::new() });
        }
    }

    // Whether what opens on a line above a node takes the line it starts in too, as the value below an `=>`.
    fn goes_in(&self, found: &[Capture], c: &Capture) -> bool {
        let row = self.line(c.from);
        let is_above = found.iter().any(|it| it.name == "anchor" && it.group == c.group && self.line(it.from) < row);

        is_above && self.is_first(c.from) && !self.said(c.from).iter().any(|it| is_outdent(it) && it.from == c.from)
    }

    pub(super) fn says(&self, name: &str, from: usize) -> bool {
        self.said(from).iter().any(|c| c.name == name && c.from == from)
    }

    // A node is asked by each line in it, and the ones around all of a file have many children.
    fn pairs(&self, node: &Node) -> Rc<Vec<Pair>> {
        let key = (node.layer(), node.from(), node.to(), node.kind().to_string());
        let known = self.pairs.borrow().get(&key).cloned();

        known.unwrap_or_else(|| {
            let pairs = Rc::new(find_pairs(node));

            self.pairs.borrow_mut().insert(key, pairs.clone());

            pairs
        })
    }
}

fn is_of(c: &Capture, node: &Node) -> bool {
    (c.from, c.to) == (node.from(), node.to())
}

fn find_pairs(node: &Node) -> Vec<Pair> {
    let mut open = Vec::new();
    let mut pairs = Vec::new();

    for child in node.children().iter().filter(|child| !child.is_named()) {
        if child.kind().ends_with(OPENERS) {
            open.push(child.from());
        } else if is_closer(child.kind())
            && let Some(opener) = open.pop()
        {
            let closer = Some(child.from()).filter(|&from| from < child.to());

            pairs.push(Pair { opener, closer, to: child.to() });
        }
    }

    pairs.extend(open.into_iter().map(|opener| Pair { opener, closer: None, to: node.to() }));

    pairs
}
