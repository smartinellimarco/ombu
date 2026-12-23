use std::cmp::Reverse;
use std::sync::Arc;

use ropey::Rope;
use tree_sitter::InputEdit;

use crate::kept::Fact;
use crate::query::{Match, Query};
use crate::text::moved;

#[derive(Clone)]
struct Scope {
    from: usize,
    to: usize,
    inherits: bool,
    parent: Option<usize>,
}

#[derive(Clone)]
struct Definition {
    scope: usize,
    name: Arc<str>,
    at: usize,
    capture: u32,
}

// Scopes, and the names defined in each, from the captures of `locals`: `local.scope`,
// `local.definition.` and what it is, and `local.reference`
// (https://tree-sitter.github.io/tree-sitter/3-syntax-highlighting.html#local-variables).
// The scopes are in the order they open, and the definitions by scope, name and place, so an edit
// that moves them leaves both orders as they were.
#[derive(Clone, Default)]
pub(crate) struct Locals {
    scopes: Vec<Scope>,
    definitions: Vec<Definition>,
}

// What a match of `locals` says. A definition can be one of the scope around the one it is in.
#[derive(Clone, PartialEq, Eq, PartialOrd, Ord)]
pub(crate) enum Local {
    Scope { from: usize, to: usize, inherits: bool },
    Definition { at: usize, pattern: usize, capture: u32, name: Arc<str>, outside: bool },
}

impl Fact for Local {
    fn read(query: &Query, found: &Match, text: &Rope, out: &mut Vec<Local>) {
        let says = |key: &str, value: &str| {
            query.setting(found.pattern, key).is_some_and(|setting| setting.value.as_deref() == Some(value))
        };

        for f in &found.found {
            let name = query.name(f.capture);

            if name == "local.scope" {
                let inherits = !says("local.scope-inherits", "false");

                out.push(Local::Scope { from: f.from, to: f.to, inherits });
            } else if name.starts_with("local.definition.") {
                out.push(Local::Definition {
                    at: f.from,
                    pattern: found.pattern,
                    capture: f.capture,
                    name: text.slice(f.from..f.to).to_string().into(),
                    outside: says("local.scope", "parent"),
                });
            }
        }
    }

    fn shift(&mut self, edit: &InputEdit) {
        match self {
            Local::Scope { from, to, .. } => {
                *from = moved(*from, edit);
                *to = moved(*to, edit);
            }
            Local::Definition { at, .. } => *at = moved(*at, edit),
        }
    }
}

impl Locals {
    pub(crate) fn new(said: &[Local], end: usize) -> Locals {
        // The whole text is the outermost.
        let mut scopes = vec![Scope { from: 0, to: end, inherits: true, parent: None }];
        let mut definitions = Vec::new();

        for local in said {
            if let &Local::Scope { from, to, inherits } = local {
                scopes.push(Scope { from, to, inherits, parent: None });
            }
        }

        let mut locals = Locals { scopes: nested(scopes), definitions: Vec::new() };

        for local in said {
            let Local::Definition { at, capture, name, outside, .. } = local else { continue };
            let mut scope = locals.scope_at(*at).unwrap_or(0);

            if *outside {
                scope = locals.scopes[scope].parent.unwrap_or(scope);
            }

            definitions.push(Definition { scope, name: name.clone(), at: *at, capture: *capture });
        }

        definitions.sort_by(|a, b| (a.scope, &a.name, a.at).cmp(&(b.scope, &b.name, b.at)));
        locals.definitions = definitions;

        locals
    }

    // The definition a name stands for: the last one before it in the nearest scope that has one.
    // The name where it is defined stands for nothing, so it keeps the color it has there.
    pub(crate) fn find(&self, name: &str, at: usize) -> Option<u32> {
        let mut next = self.scope_at(at);

        while let Some(i) = next {
            let scope = &self.scopes[i];
            let past = self.definitions.partition_point(|d| (d.scope, &*d.name, d.at) <= (i, name, at));

            if let Some(found) = self.definitions[..past].last().filter(|d| d.scope == i && &*d.name == name) {
                return (found.at < at).then_some(found.capture);
            }

            next = scope.parent.filter(|_| scope.inherits);
        }

        None
    }

    pub(crate) fn shift(&mut self, edits: &[InputEdit]) {
        for edit in edits {
            for scope in &mut self.scopes {
                scope.from = moved(scope.from, edit);
                scope.to = moved(scope.to, edit);
            }

            for definition in &mut self.definitions {
                definition.at = moved(definition.at, edit);
            }
        }
    }

    fn scope_at(&self, at: usize) -> Option<usize> {
        let mut next = self.scopes.partition_point(|scope| scope.from <= at).checked_sub(1);

        while let Some(i) = next {
            if at < self.scopes[i].to {
                return Some(i);
            }

            next = self.scopes[i].parent;
        }

        None
    }
}

fn nested(mut scopes: Vec<Scope>) -> Vec<Scope> {
    let mut open: Vec<usize> = Vec::new();

    scopes.sort_by_key(|scope| (scope.from, Reverse(scope.to)));

    for i in 0..scopes.len() {
        while open.last().is_some_and(|&last| scopes[last].to <= scopes[i].from) {
            open.pop();
        }

        scopes[i].parent = open.last().copied();
        open.push(i);
    }

    scopes
}
