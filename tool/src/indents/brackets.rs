use std::rc::Rc;

use ombu::{Capture, Node};

use super::open::is_error;
use super::{Indents, is_closer, is_opener, is_outdent};

// A node: its layer, from where to where it goes, and its kind.
pub(super) type Key = (usize, usize, usize, String);

// The brackets right in a node: where they open, where the closer starts and where they end. The parser makes a closer
// of no width up, and there is none where the text of the node can end without it. An opener of no width is of a layout.
pub(super) struct Pair {
    opener: usize,
    closer: Option<usize>,
    pub(super) to: usize,
    // Whether it has a closer with nothing of the node after it.
    pub(super) is_last: bool,
}

impl Indents<'_> {
    // A bracket opens a level up to its closer, unless the query says something of it or of the node it is in. What is
    // aligned in brackets says where its closer goes too.
    pub(super) fn add_brackets(&self, found: &mut Vec<Capture>, last: usize, at: usize) {
        let cut = self.cut_by_an_error(last, at);
        let mut nodes = self.around_a_line(last, at);
        let mut added = Vec::new();

        nodes.retain(|node| !cut.contains(node));

        for node in nodes.iter().chain(&cut) {
            let is_cut = cut.contains(node);

            if is_error(node) || !node.has_query("indents") || !self.is_line_of(node.layer(), at) {
                continue;
            }

            let opens =
                |c: &Capture| ["indent", "indent.twice"].contains(&c.name) && is_of(c, node) && !self.goes_in(found, c);
            let is_level = found.iter().any(opens);
            let is_aligned = found.iter().any(|c| c.name.starts_with("align") && is_of(c, node));

            for pair in self.pairs(node).iter() {
                let goes_on = is_cut && pair.closer.is_none();
                let to = if goes_on { usize::MAX } else { pair.to };
                let holds = if pair.closer.is_some() { to > at } else { to >= last };

                if is_aligned || !holds || self.says("opener", pair.opener) && !self.opens_a_range(pair.opener) {
                    continue;
                }

                if !self.says("opener", pair.opener) {
                    let name = if goes_on || !is_level { "indent" } else { "bracket" };

                    added.push((name, pair.opener, to, node.layer()));
                }

                if let Some(closer) = pair.closer
                    && !found.iter().any(|c| is_outdent(c) && c.from == closer)
                {
                    added.push(("outdent", closer, to, node.layer()));
                }
            }
        }

        for (name, from, to, layer) in added {
            found.push(Capture { name, from, to, group: 0, layer, settings: Vec::new() });
        }
    }

    // Whether what opens on a line above a node takes the line it starts in too, as the value below an `=>`.
    fn goes_in(&self, found: &[Capture], c: &Capture) -> bool {
        let row = self.line(c.from);
        let is_above = found.iter().any(|it| it.name == "anchor" && it.group == c.group && self.line(it.from) < row);

        is_above && self.is_first(c.from) && !self.said(c.from).iter().any(|it| is_outdent(it) && it.from == c.from)
    }

    // The nodes the text that ends at `last` is in, and the ones a line is in, whatever its language: `last` can be out
    // of a piece of code that the line is in the middle of.
    fn around_a_line(&self, last: usize, at: usize) -> Vec<Node> {
        let mut nodes: Vec<Node> = self.around(last).collect();

        for node in Node::in_each_layer(self.syntax, self.left(at), at) {
            for node in node.with_own_parents() {
                if nodes.contains(&node) {
                    break;
                }

                nodes.push(node);
            }
        }

        nodes
    }

    // The nodes that end right before the error a line is in. A body with no closer yet ends in what the parser could read
    // of it, and what it leaves in the error is in the body too.
    fn cut_by_an_error(&self, last: usize, at: usize) -> Vec<Node> {
        let errors = self.around(last).chain(self.around(self.right(at))).filter(is_error);
        let before =
            |error: Node| self.around(self.text_before(error.from())).take_while(move |it| it.to() <= error.from());

        errors.flat_map(before).collect()
    }

    // Whether the bracket at `from` is where what the query says opens starts.
    fn opens_a_range(&self, from: usize) -> bool {
        let said = self.said(from);
        let opener = said.iter().find(|c| c.name == "opener" && c.from == from);

        opener.is_some_and(|opener| said.iter().any(|c| c.group == opener.group && c.name.starts_with("indent")))
    }

    pub(super) fn says(&self, name: &str, from: usize) -> bool {
        self.said(from).iter().any(|c| c.name == name && c.from == from)
    }

    // A node is asked by each line in it, and the ones around all of a file have many children.
    pub(super) fn pairs(&self, node: &Node) -> Rc<Vec<Pair>> {
        let key = key(node);
        let known = self.pairs.borrow().get(&key).cloned();

        known.unwrap_or_else(|| {
            let pairs = Rc::new(find_pairs(node));

            self.pairs.borrow_mut().insert(key, pairs.clone());

            pairs
        })
    }
}

fn key(node: &Node) -> Key {
    (node.layer(), node.from(), node.to(), node.kind().to_string())
}

fn is_of(c: &Capture, node: &Node) -> bool {
    (c.from, c.to) == (node.from(), node.to())
}

// A `<` is a bracket when its `>` is in the same node, and a sign when it is alone. What a macro is given is loose
// tokens, where a `>>` can close two and a `<` compare.
fn are_angles_closed(children: &[Node]) -> bool {
    let mut open = 0;

    for child in children {
        match child.kind() {
            "<" => open += 1,
            ">" if open == 0 => return false,
            ">" => open -= 1,
            _ => {}
        }
    }

    open == 0
}

fn find_pairs(node: &Node) -> Vec<Pair> {
    let children = node.own_children();
    let has_angles = are_angles_closed(&children);
    let mut open = Vec::new();
    let mut pairs = Vec::new();

    for (i, child) in children.iter().enumerate().filter(|(_, child)| !child.is_named()) {
        let kind = child.kind();

        if (is_opener(kind) || has_angles && kind == "<") && child.from() < child.to() {
            open.push(child.from());
        } else if (is_closer(kind) || has_angles && kind == ">")
            && let Some(opener) = open.pop()
        {
            let closer = Some(child.from()).filter(|&from| from < child.to());

            pairs.push(Pair { opener, closer, to: child.to(), is_last: i + 1 == children.len() });
        }
    }

    pairs.extend(open.into_iter().map(|opener| Pair { opener, closer: None, to: node.to(), is_last: false }));

    pairs
}
