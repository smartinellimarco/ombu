use std::time::{Duration, Instant};

use gauchito_core::Buffer;
use ropey::Rope;

use super::{edit, language, languages, parse};
use crate::Syntax;

fn report(what: &str, limit: Duration, mut work: impl FnMut()) {
    let mut took = Duration::MAX;

    for _ in 0..10 {
        let start = Instant::now();

        work();
        took = took.min(start.elapsed());
    }

    eprintln!("{what}: {took:?} (limit {limit:?})");
    assert!(took < limit, "{what} took {took:?}, over {limit:?}");
}

const LOCALS: &str = r#"
[(chunk) (function_declaration)] @local.scope
(parameters (identifier) @local.definition.variable.parameter)
(variable_declaration (assignment_statement (variable_list (identifier) @local.definition.variable)))
(identifier) @local.reference"#;

const HIGHLIGHTS: &str = r#"
(identifier) @variable
(string) @string
(number) @number
["local" "function" "end" "return"] @keyword
["(" ")" "," "="] @punctuation
((identifier) @constant (#match? @constant "^[A-Z]+$"))"#;

#[test]
#[ignore]
fn a_key_in_a_big_file() {
    let lua = language("lua", &[("locals", LOCALS), ("highlights", HIGHLIGHTS)]);
    let known = languages(&[&lua]);
    let source = "function move(a, b)\n  local sum = add(a, b, 10)\n  return sum, 'text', MAX\nend\n".repeat(2_500);
    let mut buf = Buffer::from_rope(Rope::from_str(&source));
    let mut syntax = Syntax::default();
    let ms = Duration::from_millis;

    report("10k lines from nothing", ms(120), || syntax = parse(buf.text(), "lua", &Syntax::default(), &known));

    let middle = buf.text().len() / 2;
    let start = buf.version();

    edit(&mut buf, middle, middle, "x");

    let edits = buf.since(start);

    report("a key moves the tree", ms(1), || {
        let mut moved = syntax.clone();

        moved.shift(buf.text(), &edits);
    });

    syntax.shift(buf.text(), &edits);

    report("a key, parsed", ms(40), || drop(parse(buf.text(), "lua", &syntax, &known)));
    report("the colors of 60 lines", ms(1), || {
        assert!(syntax.captures(buf.text(), "highlights", middle, middle + 1_200).len() > 300);
    });
}

#[test]
#[ignore]
fn a_screen_of_a_huge_table() {
    let lua = language("lua", &[("highlights", "(table_constructor (field value: (_) @value)) (number) @number")]);
    let source = format!("t = {{\n{}}}", "  { 1, 2 },\n".repeat(50_000));
    let text = Rope::from_str(&source);
    let syntax = parse(&text, "lua", &Syntax::default(), &languages(&[&lua]));
    let middle = text.len() / 2;

    report("60 lines of a table of 50k", Duration::from_millis(60), || {
        assert!(syntax.captures(&text, "highlights", middle, middle + 720).len() < 400);
    });
}

#[test]
#[ignore]
fn a_key_among_thousands_of_layers() {
    let source = r#"((string_content) @injection.content (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", source)]);
    let known = languages(&[&lua, &language("json", &[("highlights", "(number) @number")])]);
    let mut buf = Buffer::from_rope(Rope::from_str(&"x = '[1, 2, 3]'\n".repeat(5_000)));
    let mut syntax = Syntax::default();
    let ms = Duration::from_millis;

    report("5k layers from nothing", ms(250), || syntax = parse(buf.text(), "lua", &Syntax::default(), &known));

    let middle = buf.text().len() / 2;
    let start = buf.version();

    edit(&mut buf, middle, middle, "x");

    let edits = buf.since(start);

    report("a key moves 5k layers", ms(3), || {
        let mut moved = syntax.clone();

        moved.shift(buf.text(), &edits);
    });

    syntax.shift(buf.text(), &edits);

    report("a key among 5k layers, parsed", ms(40), || drop(parse(buf.text(), "lua", &syntax, &known)));
    report("the colors of 60 lines among 5k layers", ms(2), || {
        assert!(syntax.captures(buf.text(), "highlights", middle, middle + 960).len() > 100);
    });
}
