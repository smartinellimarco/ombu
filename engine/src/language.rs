use std::collections::{HashMap, HashSet};
use std::path::Path;

use anyhow::{Context, anyhow};

use crate::parsers;
use crate::query::Query;

pub struct Language {
    name: String,
    pub(crate) grammar: tree_sitter::Language,
    queries: HashMap<String, Query>,
}

impl Language {
    // A grammar exports itself as `tree_sitter_` and its name, and its file goes by that name.
    pub fn load(path: &Path, sources: HashMap<String, String>) -> anyhow::Result<Language> {
        let bytes = std::fs::read(path)?;
        let name = path.file_stem().and_then(|stem| stem.to_str()).context("a grammar is named by its file")?;
        let grammar = parsers::store()?.load_language(name, &bytes).map_err(|e| anyhow!(e.message))?;
        let mut queries = HashMap::new();

        for (kind, source) in sources {
            let query = Query::new(&grammar, &source).with_context(|| kind.clone())?;

            queries.insert(kind, query);
        }

        Ok(Language { name: name.to_string(), grammar, queries })
    }

    pub fn name(&self) -> &str {
        &self.name
    }

    pub(crate) fn query(&self, kind: &str) -> Option<&Query> {
        self.queries.get(kind)
    }

    // Of the queries whose answer is kept from one parse to the next.
    pub(crate) fn by_supertype(&self) -> HashSet<u16> {
        let kept = [self.query("injections"), self.query("locals")];

        kept.into_iter().flatten().flat_map(|query| query.by_supertype.iter().copied()).collect()
    }
}
