mod captures;
mod injections;
mod language;
mod locals;
mod moves;
mod node;
mod perf;

use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::Arc;
use std::sync::atomic::AtomicBool;

use ropey::Rope;

use crate::{Edit, Language, Languages, Syntax};

// A text, and each edit made to it with the text it left. Its version is how many edits it has.
struct Typed {
    text: Rope,
    edits: Vec<(Rope, Edit)>,
}

impl Typed {
    fn new(text: Rope) -> Typed {
        Typed { text, edits: Vec::new() }
    }

    fn text(&self) -> &Rope {
        &self.text
    }

    fn version(&self) -> usize {
        self.edits.len()
    }

    fn shift(&self, syntax: &mut Syntax, version: usize) {
        for (text, edit) in &self.edits[version..] {
            syntax.shift(text, std::slice::from_ref(edit));
        }
    }
}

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

        let ranges: Vec<_> = layer.stretches.ranges.iter().map(|range| (range.start_byte, range.end_byte)).collect();

        out.push(format!("{} {:?} {ranges:?} {nodes}", layer.language.name(), layer.parent));
    }

    out
}

fn edit(buf: &mut Typed, from: usize, to: usize, text: &str) {
    let removed = buf.text.slice(from..to).to_string();

    buf.text.remove(from..to);
    buf.text.insert(from, text);
    buf.edits.push((buf.text.clone(), Edit { from, removed, new_to: from + text.len() }));
}
