use std::collections::{HashMap, HashSet};
use std::ops::Range;

use anyhow::{anyhow, bail};
use ropey::{LineType, Rope};
use streaming_iterator::StreamingIterator;
use tree_sitter::{Language, Node, QueryCursor, QueryPredicate, QueryPredicateArg};

use crate::parents::Parents;
use crate::text::Text;

// Matches of one cursor that are open at a time. Past it the oldest is dropped, so a file made to
// open a million of them stays fast. Helix and Neovim have the same number.
const OPEN: u32 = 256;

enum Test {
    Kind(Vec<String>),
    Parent(Vec<String>),
    Ancestor(Vec<String>),
    HeldBy(Vec<String>),
    BreaksIn(Vec<String>),
    BreaksFirstIn(Vec<String>),
    NextTo(u32),
    SameLine(u32),
    OneLine,
    FirstOnLine,
    Outermost,
}

struct Filter {
    capture: u32,
    test: Test,
    wanted: bool,
}

// `#offset!` moves the two ends of a capture by rows and columns.
struct Offset {
    capture: u32,
    from: (isize, isize),
    to: (isize, isize),
}

pub(crate) struct Setting {
    capture: Option<u32>,
    pub(crate) key: String,
    pub(crate) value: Option<String>,
}

#[derive(Default)]
struct Pattern {
    filters: Vec<Filter>,
    offsets: Vec<Offset>,
    settings: Vec<Setting>,
    not_local: bool,
}

pub(crate) struct Query {
    inner: tree_sitter::Query,
    patterns: Vec<Pattern>,
    pub(crate) by_supertype: HashSet<u16>,
}

pub(crate) struct Found<'t> {
    pub(crate) capture: u32,
    pub(crate) node: Node<'t>,
    pub(crate) from: usize,
    pub(crate) to: usize,
}

pub(crate) struct Match<'t> {
    pub(crate) pattern: usize,
    pub(crate) found: Vec<Found<'t>>,
}

impl Match<'_> {
    pub(crate) fn touches(&self, from: usize, to: usize) -> bool {
        self.found.iter().any(|f| f.from < to && from < f.to)
    }
}

impl Query {
    pub(crate) fn new(grammar: &Language, source: &str) -> anyhow::Result<Query> {
        let inner = tree_sitter::Query::new(grammar, source)?;
        let mut patterns = Vec::new();

        for i in 0..inner.pattern_count() {
            let pattern = Pattern::new(&inner, i).map_err(|e| {
                let line = source[..inner.start_byte_for_pattern(i)].matches('\n').count() + 1;

                anyhow!("Query error at {line}:1. {e}")
            })?;

            patterns.push(pattern);
        }

        Ok(Query { by_supertype: by_supertype(grammar, source), inner, patterns })
    }

    pub(crate) fn name(&self, capture: u32) -> &str {
        self.inner.capture_names()[capture as usize]
    }

    pub(crate) fn not_local(&self, pattern: usize) -> bool {
        self.patterns[pattern].not_local
    }

    pub(crate) fn setting(&self, pattern: usize, key: &str) -> Option<&Setting> {
        self.patterns[pattern].settings.iter().find(|setting| setting.key == key)
    }

    // What a pattern says of the whole language, as one with no captures does.
    pub(crate) fn says(&self, key: &str, value: &str) -> bool {
        self.patterns.iter().flat_map(|p| &p.settings).any(|s| s.key == key && s.value.as_deref() == Some(value))
    }

    // What `#set!` said of a capture: of itself, or of the whole pattern.
    pub(crate) fn settings(&self, pattern: usize, capture: u32) -> impl Iterator<Item = &Setting> {
        self.patterns[pattern].settings.iter().filter(move |s| s.capture.is_none_or(|c| c == capture))
    }

    // Every match whose pattern starts at a node that reaches the range, whole. One of several nodes in
    // a row starts at the parent of them.
    pub(crate) fn matches<'t>(&self, root: Node<'t>, text: Text, range: Range<usize>) -> Vec<Match<'t>> {
        let mut cursor = QueryCursor::new();
        let parents = Parents::new(root, range.clone());
        let mut out = Vec::new();

        cursor.set_match_limit(OPEN);
        cursor.set_byte_range(range);

        let mut matches = cursor.matches(&self.inner, root, text);

        while let Some(m) = matches.next() {
            let pattern = &self.patterns[m.pattern_index];
            let mut found = Vec::new();

            for c in m.captures() {
                found.push(Found { capture: c.index, node: c.node, from: c.node.start_byte(), to: c.node.end_byte() });
            }

            if !pattern.filters.iter().all(|filter| filter.passes(&found, &parents, text)) {
                continue;
            }

            for offset in &pattern.offsets {
                offset.apply(&mut found, text.rope);
            }

            out.push(Match { pattern: m.pattern_index, found });
        }

        out
    }

    pub(crate) fn is_cut(&self, root: Node, text: Text) -> bool {
        let mut cursor = QueryCursor::new();

        cursor.set_match_limit(OPEN);

        let mut matches = cursor.matches(&self.inner, root, text);

        while matches.next().is_some() {}

        cursor.did_exceed_match_limit()
    }
}

impl Pattern {
    fn new(query: &tree_sitter::Query, i: usize) -> anyhow::Result<Pattern> {
        let mut pattern = Pattern::default();

        for (property, positive) in query.property_predicates(i) {
            match (&*property.key, positive) {
                ("local", false) => pattern.not_local = true,
                (key, true) => bail!("unknown predicate #is? {key}"),
                (key, false) => bail!("unknown predicate #is-not? {key}"),
            }
        }

        for property in query.property_settings(i) {
            pattern.settings.push(Setting {
                capture: property.capture_id.map(|c| c as u32),
                key: property.key.to_string(),
                value: property.value.as_ref().map(|value| value.to_string()),
            });
        }

        for predicate in query.general_predicates(i) {
            if &*predicate.operator == "offset!" {
                pattern.offsets.push(Offset::new(predicate)?);
            } else {
                pattern.filters.push(Filter::new(predicate)?);
            }
        }

        Ok(pattern)
    }
}

impl Filter {
    fn new(predicate: &QueryPredicate) -> anyhow::Result<Filter> {
        let name = &*predicate.operator;
        let Some((QueryPredicateArg::Capture(capture), args)) = predicate.args.split_first() else {
            bail!("#{name} takes a capture first");
        };
        let (wanted, asked) = match name.strip_prefix("not-") {
            Some(asked) => (false, asked),
            None => (true, name),
        };
        let test = match (asked, args) {
            ("kind-eq?", kinds) => Test::Kind(strings(name, kinds)?),
            ("has-parent?", kinds) => Test::Parent(strings(name, kinds)?),
            ("has-ancestor?", kinds) => Test::Ancestor(strings(name, kinds)?),
            ("held-by?", kinds) => Test::HeldBy(strings(name, kinds)?),
            ("breaks-in?", kinds) => Test::BreaksIn(strings(name, kinds)?),
            ("breaks-first-in?", kinds) => Test::BreaksFirstIn(strings(name, kinds)?),
            ("next-to?", [QueryPredicateArg::Capture(other)]) => Test::NextTo(*other),
            ("same-line?", [QueryPredicateArg::Capture(other)]) => Test::SameLine(*other),
            ("one-line?", []) => Test::OneLine,
            ("outermost?", []) => Test::Outermost,
            ("first-on-line?", []) => Test::FirstOnLine,
            _ => bail!("unknown predicate #{name}"),
        };

        Ok(Filter { capture: *capture, test, wanted })
    }

    fn passes<'t>(&self, found: &[Found<'t>], parents: &Parents<'t>, text: Text) -> bool {
        let mut asked = found.iter().filter(|f| f.capture == self.capture);

        asked.all(|f| self.test.holds(f.node, found, parents, text) == self.wanted)
    }
}

impl Test {
    fn holds<'t>(&self, node: Node<'t>, found: &[Found<'t>], parents: &Parents<'t>, text: Text) -> bool {
        match self {
            Test::Kind(kinds) => is(node, kinds),
            Test::Parent(kinds) => parents.of(node).is_some_and(|parent| is(parent, kinds)),
            Test::Ancestor(kinds) => parents.around(node).any(|ancestor| is(ancestor, kinds)),
            Test::HeldBy(kinds) => {
                let holder = parents.around(node).find(|ancestor| ancestor.start_byte() < node.start_byte());

                holder.is_some_and(|holder| is(holder, kinds))
            }
            Test::BreaksIn(kinds) => {
                let mut edge = std::iter::successors(Some(node), |node| node.child(0));
                let is_asked = |it: Node| if kinds.is_empty() { it.kind() == node.kind() } else { is(it, kinds) };

                edge.any(|it| is_asked(it) && has_break(it, text))
            }
            Test::BreaksFirstIn(kinds) => first_break(node, text).is_some_and(|holder| is(holder, kinds)),
            Test::NextTo(other) => {
                let Some(other) = found.iter().find(|f| f.capture == *other) else { return false };
                let between = text.end_of(node)..other.node.start_byte();

                between.start <= between.end && text.rope.slice(between).chars().all(char::is_whitespace)
            }
            Test::SameLine(other) => {
                let Some(other) = found.iter().find(|f| f.capture == *other) else { return false };

                row(node.start_byte(), text.rope) == row(other.node.start_byte(), text.rope)
            }
            // A node can end after the line break that closes it.
            Test::OneLine => {
                let (from, to) = (node.start_byte(), text.end_of(node));
                let blanks = text.rope.slice(from..to).chars_at(to - from).reversed();
                let blanks = blanks.take_while(|c| c.is_whitespace()).filter(|&c| c == '\n').count();

                row(from, text.rope) == row(to, text.rope) - blanks
            }
            Test::Outermost => parents.of(node).is_none_or(|parent| parent.kind() != node.kind()),
            Test::FirstOnLine => {
                let line = text.rope.line_to_byte_idx(row(node.start_byte(), text.rope), LineType::LF);

                text.rope.slice(line..node.start_byte()).chars().all(char::is_whitespace)
            }
        }
    }
}

// The line of `at`. The one tree-sitter has of a node counts the line breaks that are only in what the parser reads.
fn row(at: usize, text: &Rope) -> usize {
    text.byte_to_line_idx(at, LineType::LF)
}

// Whether two children of a node are in lines of their own.
fn has_break(node: Node, text: Text) -> bool {
    let mut cursor = node.walk();
    let children: Vec<_> = node.children(&mut cursor).collect();

    children.windows(2).any(|pair| row(text.end_of(pair[0]), text.rope) < row(pair[1].start_byte(), text.rope))
}

// The innermost node that is on both sides of the first line break of another.
fn first_break<'t>(node: Node<'t>, text: Text) -> Option<Node<'t>> {
    let end = text.end_of(node);
    let text = text.rope;
    let (from, to) = (row(node.start_byte(), text), row(end, text));

    if from == to {
        return None;
    }

    let below = text.line_to_byte_idx(from + 1, LineType::LF);
    let above = text.slice(node.start_byte()..below);
    let before = below - above.chars_at(above.len()).reversed().take_while(|c| c.is_whitespace()).count();
    let after =
        below + text.slice(below..).chars().take_while(|c| c.is_whitespace()).map(char::len_utf8).sum::<usize>();

    if after < end { node.descendant_for_byte_range(before - 1, after + 1) } else { None }
}

impl Offset {
    fn new(predicate: &QueryPredicate) -> anyhow::Result<Offset> {
        let Some((QueryPredicateArg::Capture(capture), args)) = predicate.args.split_first() else {
            bail!("#offset! takes a capture first");
        };
        let mut by = Vec::new();

        for arg in strings("offset!", args)? {
            by.push(arg.parse()?);
        }

        let [from_row, from_column, to_row, to_column] = by[..] else {
            bail!("#offset! takes a capture and four numbers");
        };

        Ok(Offset { capture: *capture, from: (from_row, from_column), to: (to_row, to_column) })
    }

    fn apply(&self, found: &mut [Found], text: &Rope) {
        for f in found.iter_mut().filter(|f| f.capture == self.capture) {
            let from = displaced(text, f.from, self.from);
            let to = displaced(text, f.to, self.to);

            f.to = to.max(from);
            f.from = from;
        }
    }
}

fn displaced(text: &Rope, at: usize, (rows, columns): (isize, isize)) -> usize {
    let row = text.byte_to_line_idx(at, LineType::LF);
    let column = at - text.line_to_byte_idx(row, LineType::LF);
    let row = row.saturating_add_signed(rows).min(text.len_lines(LineType::LF) - 1);
    let column = column.saturating_add_signed(columns).min(text.line(row, LineType::LF).len());

    text.floor_char_boundary(text.line_to_byte_idx(row, LineType::LF) + column)
}

fn is(node: Node, kinds: &[String]) -> bool {
    kinds.iter().any(|kind| kind == node.kind())
}

fn strings(name: &str, args: &[QueryPredicateArg]) -> anyhow::Result<Vec<String>> {
    let mut out = Vec::new();

    for arg in args {
        match arg {
            QueryPredicateArg::String(s) => out.push(s.to_string()),
            QueryPredicateArg::Capture(_) => bail!("#{name} takes one capture and then strings"),
        }
    }

    Ok(out)
}

// The kinds of node a query asks for by a supertype, as `(pattern/variable)`, and that others have too:
// a tree doesn't say which one a node is of.
fn by_supertype(grammar: &Language, source: &str) -> HashSet<u16> {
    let mut supertypes: HashMap<u16, usize> = HashMap::new();
    let mut asked = HashSet::new();

    for supertype in grammar.supertypes() {
        let name = grammar.node_kind_for_id(*supertype).unwrap_or_default();
        let is_whole = source.split(&format!("({name}")).skip(1).any(|rest| rest.starts_with([')', ' ', '\n']));

        for kind in grammar.subtypes_for_supertype(*supertype) {
            let kind = grammar.node_kind_for_id(*kind).unwrap_or_default();
            let id = grammar.id_for_node_kind(kind, true);

            *supertypes.entry(id).or_default() += 1;

            if is_whole || source.contains(&format!("({name}/{kind}")) {
                asked.insert(id);
            }
        }
    }

    asked.retain(|id| supertypes[id] > 1);

    asked
}
