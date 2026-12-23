use std::sync::Arc;

use anyhow::{Context, Result, bail};
use ombu::{Capture, Node, Syntax};
use ropey::Rope;

use crate::library::Library;
use crate::root;
use crate::table::Table;

const WIDTH: usize = 60;

// The tree of a file, a node per line under the one that has it, with the text of the ones that have no
// more nodes and what a kind of query says of each.
pub fn tree(table: Table, path: &str, language: Option<&String>, kind: &str) -> Result<()> {
    let text = std::fs::read_to_string(path)?;
    let name = match language {
        Some(said) => table.named(said).with_context(|| format!("{said} is no language"))?,
        None => table.of_file(path, &text).context("no language has this file")?,
    };
    let name = name.to_string();
    let library = Library::new(table, root().join("grammars"));
    let text = Rope::from_str(&text);
    let syntax = Arc::new(library.parse(&text, &name, &Syntax::default())?);
    let captures = syntax.captures(&text, kind, 0, text.len());
    let Some(mut top) = Node::at(&syntax, 0, text.len()) else { bail!("no grammar reads {name}") };

    while let Some(parent) = top.parent() {
        top = parent;
    }

    let mut todo = vec![(top, 0)];

    while let Some((node, depth)) = todo.pop() {
        let children = node.children();

        println!("{}{}", "  ".repeat(depth), said(&node, &text, &captures, children.is_empty()));
        todo.extend(children.into_iter().rev().map(|child| (child, depth + 1)));
    }

    Ok(())
}

fn said(node: &Node, text: &Rope, captures: &[Capture], is_leaf: bool) -> String {
    let its = text.slice(node.from()..node.to()).to_string();
    let mut out = if node.is_named() { node.kind().to_string() } else { format!("{:?}", node.kind()) };

    if is_leaf && its != node.kind() {
        out += &format!(" `{}`", its.chars().take(WIDTH).collect::<String>().replace('\n', "\\n"));
    }

    for capture in captures.iter().filter(|c| c.from == node.from() && c.to == node.to()) {
        out += &format!(" @{}", capture.name);
    }

    out
}
