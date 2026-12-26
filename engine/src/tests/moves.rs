use std::sync::atomic::AtomicBool;

use ropey::Rope;

use super::{Rng, Typed, captures, dump, edit, fresh, language, languages, parse};
use crate::{Languages, Syntax};

const LUA: &str = "local a = '[1, \"b\"]'\n-- <p>one\nfunction f(a) return a end\n-- </p>\nf('{}', '[\"\\n\"]')\n";
const HTML: &str = "<p a='1'>[1, 2]<b>{}</b> x\n y</p>\n<!-- c -->\n<ul><li>one</li><li>two</li></ul>\n";
const WORDS: &[&str] = &[
    "x",
    " ",
    "\n",
    "'",
    "[1, 2]",
    "-- <b>",
    "</b>",
    "local a = a",
    "function f(a)",
    " end ",
    "(",
    "}",
    "ñ",
    "\"k\"",
    "\\n",
];

fn known() -> Languages {
    let injections = r#"
(escape_sequence) @injection.word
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
    let mut buf = Typed::new(Rope::from_str("function f(a)\n  return a, '[1]'\nend"));
    let mut syntax = parse(buf.text(), "lua", &Syntax::default(), &known);
    let start = buf.version();

    edit(&mut buf, 0, 0, "-- ñandú\n\n");

    buf.shift(&mut syntax, start);

    assert_eq!(captures(&syntax, buf.text(), "highlights"), ["name:f", "name:a", "name:a", "parameter:a", "number:1"]);
}

// Parses again after each of many edits made at random with some words, and gives each parse to look at.
fn typed(name: &str, source: &str, words: &[&str], seen: fn(&Syntax, &Rope, &Languages)) {
    let known = known();

    for seed in 1..40 {
        let mut rng = Rng(0x9e3779b97f4a7c15 ^ seed);
        let mut buf = Typed::new(Rope::from_str(source));
        let mut syntax = parse(buf.text(), name, &Syntax::default(), &known);
        let mut at = buf.version();

        for _ in 0..30 {
            for _ in 0..1 + rng.next(3) {
                let from = buf.text().floor_char_boundary(rng.next(buf.text().len() + 1));
                let to = buf.text().floor_char_boundary((from + rng.next(6)).min(buf.text().len()));

                edit(&mut buf, from, to.max(from), words[rng.next(words.len())]);
            }

            buf.shift(&mut syntax, at);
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
        assert_eq!(syntax.stale(text), [""; 0], "{text}");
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
fn a_parse_takes_nothing_from_the_last_one_of_its_parser() {
    let known = known();
    let mut buf = Typed::new(Rope::from_str(LUA));
    let mut syntax = parse(buf.text(), "lua", &Syntax::default(), &known);

    let middle = LUA.find("return").unwrap();

    edit(&mut buf, middle, middle, "local x ");
    buf.shift(&mut syntax, 0);

    let places = |syntax: &Syntax| {
        let mut out = Vec::new();
        let mut cursor = syntax.layers[0].tree.walk();

        for i in 0..syntax.layers[0].tree.root_node().descendant_count() {
            cursor.goto_descendant(i);
            out.push(cursor.node().range());
        }

        out
    };
    let whole = places(&fresh(&buf.text().to_string(), "lua", &known).1);

    for at in 3..buf.text().len() {
        fresh(&format!("{}f('[1]')", "\n".repeat(at - 3)), "lua", &known);

        assert_eq!(places(&parse(buf.text(), "lua", &syntax, &known)), whole, "after one that ended at {at}");
    }
}

#[test]
fn a_parse_that_is_cancelled_stops_and_the_next_one_is_whole() {
    let known = known();
    let text = Rope::from_str(&"local a = { 1, 2, 'x' }\n".repeat(20_000));
    let failed = Syntax::parse(&text, "lua", &Syntax::default(), &known, &AtomicBool::new(true)).err().unwrap();

    assert_eq!(failed.to_string(), "cancelled");
    assert!(!parse(&text, "lua", &Syntax::default(), &known).layers[0].tree.root_node().has_error());
}

#[test]
fn what_is_put_after_a_node_is_not_what_it_says_until_a_parse_does() {
    let known = known();
    let mut buf = Typed::new(Rope::from_str("local a = 1\nf(a)\nb = a"));
    let mut syntax = parse(buf.text(), "lua", &Syntax::default(), &known);
    let names = |syntax: &Syntax, text: &Rope| -> Vec<String> {
        syntax.captures(text, "highlights", 0, text.len()).iter().map(|c| c.name.to_string()).collect()
    };
    let before = names(&syntax, buf.text());

    for (i, put) in ["\n", " ", "x"].iter().enumerate() {
        let end = buf.text().len();

        edit(&mut buf, end, end, put);
        buf.shift(&mut syntax, i);

        assert_eq!(names(&syntax, buf.text()), before);
    }
}

#[test]
fn a_filter_reads_a_node_without_what_was_put_after_it() {
    let source = r#"
((identifier) @is_a (#eq? @is_a "a"))
((arguments) @is_one (#one-line? @is_one))
((function_call name: (_) @_f arguments: (_) @is_next) (#next-to? @_f @is_next))"#;
    let known = languages(&[&language("lua", &[("highlights", source)])]);

    for (code, at) in [("a", 1), ("f(b)", 4), ("f(b)", 1)] {
        let mut buf = Typed::new(Rope::from_str(code));
        let mut syntax = parse(buf.text(), "lua", &Syntax::default(), &known);
        let before = syntax.captures(buf.text(), "highlights", 0, 9).len();

        edit(&mut buf, at, at, "\n    ");
        buf.shift(&mut syntax, 0);

        assert_eq!(syntax.captures(buf.text(), "highlights", 0, 9).len(), before, "{code}");
    }
}
