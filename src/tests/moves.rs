use std::sync::atomic::AtomicBool;

use gauchito_core::Buffer;
use ropey::Rope;

use super::{captures, dump, edit, fresh, language, languages, parse};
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
    let html = language("html", &[("highlights", "(tag_name) @tag")]);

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

#[test]
fn what_is_parsed_over_an_old_tree_is_what_is_parsed_from_nothing() {
    let known = known();
    let words = [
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
    ];

    for seed in 1..40 {
        let mut rng = Rng(0x9e3779b97f4a7c15 ^ seed);
        let source = "local a = '[1, \"b\"]'\n-- <p>one\nfunction f(a) return a end\n-- </p>\nf('{}')\n";
        let mut buf = Buffer::from_rope(Rope::from_str(source));
        let mut syntax = parse(buf.text(), "lua", &Syntax::default(), &known);
        let mut at = buf.version();

        for step in 0..30 {
            for _ in 0..1 + rng.next(3) {
                let from = buf.text().floor_char_boundary(rng.next(buf.text().len() + 1));
                let to = buf.text().floor_char_boundary((from + rng.next(6)).min(buf.text().len()));

                edit(&mut buf, from, to.max(from), words[rng.next(words.len())]);
            }

            syntax.shift(buf.text(), &buf.since(at));
            at = buf.version();
            syntax = parse(buf.text(), "lua", &syntax, &known);

            let (text, whole) = fresh(&buf.text().to_string(), "lua", &known);

            assert_eq!(dump(&syntax), dump(&whole), "seed {seed}, step {step}: {text}");
            assert_eq!(
                captures(&syntax, buf.text(), "highlights"),
                captures(&whole, &text, "highlights"),
                "seed {seed}, step {step}: {text}"
            );
        }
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
