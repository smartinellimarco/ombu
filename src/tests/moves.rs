use std::sync::atomic::AtomicBool;

use gauchito_core::Buffer;
use ropey::Rope;

use super::{captures, dump, edit, fresh, is_whole, language, languages, parse};
use crate::{Languages, Syntax};

struct Rng(u64);

impl Rng {
    fn next(&mut self, n: usize) -> usize {
        self.0 ^= self.0 << 13;
        self.0 ^= self.0 >> 7;
        self.0 ^= self.0 << 17;

        (self.0 % n as u64) as usize
    }
}

const LUA: &str = "local a = '[1, \"b\"]'\n-- <p>one\nfunction f(a) return a end\n-- </p>\nf('{}')\n";
const HTML: &str = "<p a='1'>[1, 2]<b>{}</b> x\n y</p>\n<!-- c -->\n<ul><li>one</li><li>two</li></ul>\n";
const WORDS: &[&str] =
    &["x", " ", "\n", "'", "[1, 2]", "-- <b>", "</b>", "local a = a", "function f(a)", " end ", "(", "}", "ñ", "\"k\""];

fn known() -> Languages {
    let injections = r#"
((string_content) @injection.content (#set! injection.language "json"))
((comment_content) @injection.content (#set! injection.language "html") (#set! injection.combined))"#;
    let locals = r#"
[(chunk) (function_declaration)] @local.scope
(parameters (identifier) @local.definition.parameter)
(variable_declaration (assignment_statement (variable_list (identifier) @local.definition.variable)))
(identifier) @local.reference"#;
    let lua = language("lua", &[("injections", injections), ("locals", locals), ("highlights", "(identifier) @name")]);
    let json = language("json", &[("highlights", "(number) @number (string) @string")]);
    let inside = r#"((text) @injection.content (#set! injection.language "json"))"#;
    let names = "(element) @local.scope (tag_name) @local.definition.tag";
    let html = language("html", &[("injections", inside), ("locals", names), ("highlights", "(tag_name) @tag")]);

    languages(&[&lua, &json, &html])
}

#[test]
fn a_tree_moves_with_the_text_until_it_is_parsed_again() {
    let known = known();
    let mut buf = Buffer::from_rope(Rope::from_str("function f(a)\n  return a, '[1]'\nend"));
    let mut syntax = parse(buf.text(), "lua", &Syntax::default(), &known);
    let start = buf.version();

    edit(&mut buf, 0, 0, "-- ñandú\n\n");

    let edits = buf.since(start);

    syntax.shift(buf.text(), &edits);

    assert_eq!(captures(&syntax, buf.text(), "highlights"), ["name:f", "name:a", "name:a", "parameter:a", "number:1"]);
}

// Parses again after each of many edits made at random with some words, and gives each parse to look at.
fn typed(name: &str, source: &str, words: &[&str], seen: fn(&Syntax, &Rope, &Languages)) {
    let known = known();

    for seed in 1..40 {
        let mut rng = Rng(0x9e3779b97f4a7c15 ^ seed);
        let mut buf = Buffer::from_rope(Rope::from_str(source));
        let mut syntax = parse(buf.text(), name, &Syntax::default(), &known);
        let mut at = buf.version();

        for _ in 0..30 {
            for _ in 0..1 + rng.next(3) {
                let from = buf.text().floor_char_boundary(rng.next(buf.text().len() + 1));
                let to = buf.text().floor_char_boundary((from + rng.next(6)).min(buf.text().len()));

                edit(&mut buf, from, to.max(from), words[rng.next(words.len())]);
            }

            syntax.shift(buf.text(), &buf.since(at));
            at = buf.version();
            syntax = parse(buf.text(), name, &syntax, &known);
            seen(&syntax, buf.text(), &known);
        }
    }
}

#[test]
fn what_is_parsed_over_an_old_tree_is_what_is_parsed_from_nothing() {
    typed("lua", LUA, WORDS, |syntax, text, known| {
        let (_, whole) = fresh(&text.to_string(), "lua", known);

        assert_eq!(dump(syntax), dump(&whole), "{text}");
        assert_eq!(captures(syntax, text, "highlights"), captures(&whole, text, "highlights"), "{text}");
    });
}

// Over a text this broken tree-sitter itself recovers in another way from an old tree than from nothing,
// so what was kept is looked at against the tree it is of.
#[test]
fn what_was_kept_of_the_queries_is_what_they_say_of_the_whole_tree() {
    let seen = |syntax: &Syntax, text: &Rope, _: &Languages| {
        for layer in &syntax.layers {
            assert!(is_whole(layer, text), "{} in {text}", layer.name);
        }
    };

    typed("lua", LUA, &[WORDS, &["", " = ", "\n--[[", "]]"]].concat(), seen);
    typed(
        "html",
        HTML,
        &["", "x", " ", "\n", "<", ">", "&", "<b>", "</b>", "<!--", "-->", "<p a='", "</p>", "{}"],
        seen,
    );
}

#[test]
fn a_parse_that_is_cancelled_stops_and_the_next_one_is_whole() {
    let known = known();
    let text = Rope::from_str(&"local a = { 1, 2, 'x' }\n".repeat(20_000));
    let failed = Syntax::parse(&text, "lua", &Syntax::default(), &known, &AtomicBool::new(true)).err().unwrap();

    assert_eq!(failed.to_string(), "cancelled");
    assert!(!parse(&text, "lua", &Syntax::default(), &known).layers[0].tree.root_node().has_error());
}
