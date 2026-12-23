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

use crate::injections::Injection;
use crate::kept::{Kept, Side};
use crate::layer::Layer;
use crate::locals::Local;
use crate::{Language, Languages, Syntax};

struct Rng(u64);

impl Rng {
    fn next(&mut self, n: usize) -> usize {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;

        (self.0 % n as u64) as usize
    }
}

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

// If what the layer kept of its queries is what they say of the whole tree. A query over the whole
// can have more matches open than it is let, and then it is the one that is wrong.
fn is_whole(layer: &Layer, text: &Rope) -> bool {
    let root = layer.tree.root_node();
    let whole = Side { tree: &layer.tree, text, stretch: 0..usize::MAX };
    let injections = layer.language.query("injections").filter(|query| !query.is_cut(root, text));
    let locals = layer.language.query("locals").filter(|query| !query.is_cut(root, text));

    injections.is_none_or(|query| Kept::<Injection>::read(query, &whole).facts() == layer.injections.facts())
        && locals.is_none_or(|query| Kept::<Local>::read(query, &whole).facts() == layer.names.facts())
}

fn edit(buf: &mut Buffer, from: usize, to: usize, text: &str) {
    buf.apply(&[Splice::new(from, to, text.into())]);
}
