mod captures;
mod injections;
mod language;
mod languages;
mod locals;
mod moves;
mod node;
mod perf;

use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::Arc;
use std::sync::atomic::AtomicBool;

use gauchito_core::{Buffer, Splice};
use ropey::Rope;

use crate::{Language, Languages, Syntax};

fn grammar(name: &str) -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join(format!("src/tests/grammars/{name}.wasm"))
}

fn language(name: &str, queries: &[(&str, &str)]) -> Arc<Language> {
    let sources = queries.iter().map(|(kind, source)| (kind.to_string(), source.to_string())).collect();

    Arc::new(Language::load(&grammar(name), sources).unwrap())
}

fn languages(all: &[&Arc<Language>]) -> Languages {
    let mut out = HashMap::new();

    for language in all {
        out.insert(language.name().to_string(), Some((*language).clone()));
    }

    out
}

fn parse(text: &Rope, name: &str, old: &Syntax, languages: &Languages) -> Syntax {
    let parsed = Syntax::parse(text, name, old, languages, &AtomicBool::new(false)).unwrap();

    assert_eq!(parsed.missing, Vec::<String>::new());

    parsed.syntax
}

fn fresh(text: &str, name: &str, languages: &Languages) -> (Rope, Syntax) {
    let text = Rope::from_str(text);
    let syntax = parse(&text, name, &Syntax::default(), languages);

    (text, syntax)
}

// Each capture as `name:text`, in the order they come.
fn captures(syntax: &Syntax, text: &Rope, kind: &str) -> Vec<String> {
    let mut out = Vec::new();

    for c in syntax.captures(text, kind, 0, text.len()) {
        out.push(format!("{}:{}", c.name, text.slice(c.from..c.to)));
    }

    out
}

// Every layer with its stretches and its tree, the places included.
fn dump(syntax: &Syntax) -> Vec<String> {
    let mut out = Vec::new();

    for layer in &syntax.layers {
        let mut nodes = String::new();
        let mut cursor = layer.tree.walk();

        for i in 0..layer.tree.root_node().descendant_count() {
            cursor.goto_descendant(i);
            nodes.push_str(&format!("{}{:?} ", cursor.node().kind(), cursor.node().byte_range()));
        }

        let ranges: Vec<_> = layer.ranges.iter().map(|range| (range.start_byte, range.end_byte)).collect();

        out.push(format!("{} {:?} {ranges:?} {nodes}", layer.language.name(), layer.parent));
    }

    out
}

fn edit(buf: &mut Buffer, from: usize, to: usize, text: &str) {
    buf.apply(&[Splice::new(from, to, text.into())]);
}
