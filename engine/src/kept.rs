use std::ops::Range;
use std::sync::Arc;

use ropey::Rope;
use tree_sitter::{InputEdit, Tree};

use crate::query::{Match, Query};
use crate::text::Text;

pub(crate) trait Fact: Clone + Ord {
    fn read(query: &Query, found: &Match, text: &Rope, out: &mut Vec<Self>);
    fn shift(&mut self, edit: &InputEdit);
}

// A tree, the text it was parsed from and the stretch of it that isn't as in the other one.
pub(crate) struct Side<'a> {
    pub(crate) tree: &'a Tree,
    pub(crate) text: &'a Rope,
    pub(crate) stretch: Range<usize>,
}

// What a query says of a whole tree, in order. When the tree changes, what the query said of the
// stretch that changed is taken out, one by one, and what it says of it now is put in. The rest only
// moves: the counting algorithm of Gupta, Mumick and Subrahmanian, "Maintaining Views Incrementally"
// (https://doi.org/10.1145/170035.170066).
#[derive(Clone)]
pub(crate) struct Kept<T> {
    facts: Arc<Vec<T>>,
}

impl<T> Default for Kept<T> {
    fn default() -> Kept<T> {
        Kept { facts: Arc::default() }
    }
}

impl<T: Fact> Kept<T> {
    pub(crate) fn facts(&self) -> &[T] {
        &self.facts
    }

    pub(crate) fn read(query: &Query, now: &Side) -> Kept<T> {
        Kept { facts: Arc::new(said(query, now)) }
    }

    pub(crate) fn again(&self, query: &Query, before: &Side, edits: &[InputEdit], now: &Side) -> Kept<T> {
        let mut facts = self.without(said(query, before));

        shift(&mut facts, edits);
        facts.extend(said(query, now));
        facts.sort();

        Kept { facts: Arc::new(facts) }
    }

    pub(crate) fn moved(&self, edits: &[InputEdit]) -> Kept<T> {
        let mut facts = self.facts.to_vec();

        shift(&mut facts, edits);

        Kept { facts: Arc::new(facts) }
    }

    fn without(&self, mut gone: Vec<T>) -> Vec<T> {
        let mut left = Vec::new();

        for fact in self.facts.iter() {
            match gone.binary_search(fact) {
                Ok(i) => {
                    gone.remove(i);
                }
                Err(_) => left.push(fact.clone()),
            }
        }

        left
    }
}

fn shift<T: Fact>(facts: &mut [T], edits: &[InputEdit]) {
    for fact in facts {
        for edit in edits {
            fact.shift(edit);
        }
    }
}

fn said<T: Fact>(query: &Query, side: &Side) -> Vec<T> {
    let mut out = Vec::new();

    for found in query.matches(side.tree.root_node(), Text { rope: side.text, put: &[] }, side.stretch.clone()) {
        T::read(query, &found, side.text, &mut out);
    }

    out.sort();

    out
}
