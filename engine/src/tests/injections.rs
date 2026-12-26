use std::collections::HashMap;
use std::sync::atomic::AtomicBool;

use ropey::Rope;

use super::{captures, fresh, language, languages};
use crate::stretches::{As, Word};
use crate::{Languages, Syntax};

const JSON: &[(&str, &str)] = &[("highlights", "(number) @json.number (string) @json.string")];

// A string takes the language the comment before it says.
const TAGGED: &str = r#"
((comment content: (comment_content) @injection.language)
  . (variable_declaration (assignment_statement
    (expression_list (string content: (string_content) @injection.content)))))"#;

fn layers(syntax: &Syntax) -> Vec<(String, Vec<(usize, usize)>)> {
    let mut out = Vec::new();

    for layer in &syntax.layers {
        let ranges = layer.stretches.ranges.iter().map(|range| (range.start_byte, range.end_byte)).collect();

        out.push((layer.language.name().to_string(), ranges));
    }

    out.remove(0);

    out
}

#[test]
fn a_name_the_languages_lack_is_answered_and_one_said_to_be_none_is_left_alone() {
    let lua = language("lua", &[("injections", TAGGED)]);
    let text = Rope::from_str("-- json\nlocal a = '[1]'\n--  yaml \nlocal b = 'x: 1'");
    let ask = |languages: &Languages| {
        Syntax::parse(&text, "lua", &Syntax::default(), languages, &AtomicBool::new(false)).unwrap()
    };

    assert_eq!(ask(&HashMap::new()).missing, ["lua"]);

    let mut known = languages(&[&lua]);

    assert_eq!(ask(&known).missing, ["json", "yaml"]);

    known.insert("json".into(), Some(language("json", JSON)));
    known.insert("yaml".into(), None);

    let parsed = ask(&known);

    assert!(parsed.missing.is_empty());
    assert_eq!(layers(&parsed.syntax), [("json".into(), vec![(19, 22)])]);
    assert_eq!(captures(&parsed.syntax, &text, "highlights"), ["json.number:1"]);
}

#[test]
fn a_file_of_a_language_that_is_none_has_no_layers() {
    let known = HashMap::from([("lua".to_string(), None)]);
    let (text, syntax) = fresh("x = 1", "lua", &known);

    assert!(syntax.layers.is_empty());
    assert!(syntax.captures(&text, "highlights", 0, 5).is_empty());
}

#[test]
fn inside_a_stretch_only_its_language_speaks_and_the_holes_are_of_the_one_above() {
    let source = "((string_content) @injection.content (#set! injection.language \"json\"))";
    let marks = "(string) @string (string_content) @content (escape_sequence) @escape";
    let with = |setting: &str| {
        let injections = source.replace("))", &format!(") {setting})"));
        let lua = language("lua", &[("injections", &injections), ("highlights", marks)]);
        let (text, syntax) = fresh(r"x = '[1,\n2]'", "lua", &languages(&[&lua, &language("json", JSON)]));

        (layers(&syntax)[0].1.clone(), captures(&syntax, &text, "highlights"))
    };

    assert_eq!(
        with(""),
        (
            vec![(5, 8), (10, 12)],
            vec![
                r"string:'[1,\n2]'".into(),
                r"content:[1,\n2]".into(),
                "json.number:1".into(),
                r"escape:\n".into(),
                "json.number:2".into()
            ]
        )
    );
    assert_eq!(
        with("(#set! injection.include-children)"),
        (
            vec![(5, 12)],
            vec![r"string:'[1,\n2]'".into(), r"content:[1,\n2]".into(), "json.number:1".into(), "json.number:2".into()]
        )
    );
}

#[test]
fn what_a_recovery_made_up_right_after_a_stretch_is_out_of_it() {
    let queries = [
        ("injections", r#"((number) @injection.content (#set! injection.language "lua"))"#),
        ("highlights", r#"(array "]" @end)"#),
    ];
    let lua = language("lua", &[("highlights", "(number) @number")]);
    let (text, syntax) = fresh("[1\n", "json", &languages(&[&language("json", &queries), &lua]));

    assert_eq!(captures(&syntax, &text, "highlights"), ["number:1", "end:"]);
}

#[test]
fn where_two_stretches_meet_the_later_pattern_wins_and_the_other_keeps_the_rest() {
    let json = r#"((string_content) @injection.content (#set! injection.language "json"))"#;
    let html = r#"((string_content) @injection.content (#set! injection.language "html"))"#;
    let around =
        r#"((string) @injection.content (#set! injection.language "html") (#set! injection.include-children))"#;
    type Layers<'a> = &'a [(&'a str, &'a [(usize, usize)])];

    let expected: [(&[&str], Layers); 3] = [
        (&[html, json], &[("json", &[(5, 8)])]),
        (&[json, around], &[("html", &[(4, 9)])]),
        (&[around, json], &[("html", &[(4, 5), (8, 9)]), ("json", &[(5, 8)])]),
    ];

    for (patterns, expected) in expected {
        let lua = language("lua", &[("injections", &patterns.concat())]);
        let known = languages(&[&lua, &language("json", JSON), &language("html", &[])]);
        let (_, syntax) = fresh("x = '[1]'", "lua", &known);
        let expected: Vec<_> = expected.iter().map(|(name, ranges)| (name.to_string(), ranges.to_vec())).collect();

        assert_eq!(layers(&syntax), expected);
    }
}

#[test]
fn a_combined_pattern_reads_every_match_as_one_text() {
    let source =
        r#"((string_content) @injection.content (#set! injection.language "json") (#set! injection.combined))"#;
    let lua = language("lua", &[("injections", source)]);
    let known = languages(&[&lua, &language("json", &[("folds", "(array) @a")])]);
    let (text, syntax) = fresh("x = '[1,' y = '2]'", "lua", &known);

    assert_eq!(layers(&syntax), [("json".into(), vec![(5, 8), (15, 17)])]);
    assert_eq!(captures(&syntax, &text, "folds"), ["a:[1,' y = '2]"]);
    assert_eq!(syntax.captures(&text, "folds", 10, 11).len(), 1, "between its stretches too");
}

#[test]
fn a_text_in_pieces_goes_on_below_the_last_one() {
    let source =
        r#"((string_content) @injection.content (#set! injection.language "json") (#set! injection.combined))"#;
    let known = languages(&[&language("lua", &[("injections", source)]), &language("json", &[])]);
    let (_, syntax) = fresh("x = '[1,' y = '2]' z = 3", "lua", &known);

    assert_eq!(syntax.ends_before(20, 20), [17]);
    assert_eq!(syntax.ends_before(12, 12), Vec::<usize>::new(), "the last one is still below");
}

#[test]
fn a_line_is_of_what_it_starts_in_or_is_between_the_pieces_of() {
    let source =
        |setting: &str| format!(r#"((string_content) @injection.content (#set! injection.language "json"){setting})"#);
    let of = |setting: &str, text: &str, start: usize, at: usize| {
        let lua = language("lua", &[("injections", &source(setting))]);
        let (_, syntax) = fresh(text, "lua", &languages(&[&lua, &language("json", &[])]));

        (syntax.is_line_of(1, start, at), syntax.is_line_below_of(1))
    };
    let whole = "x = [[\n  1\n  ]]";
    let pieces = "x = '1'\ny = '2'\nz = 3";

    assert_eq!(of("", whole, 7, 9), (true, true), "its text is in it");
    assert_eq!(of("", whole, 11, 13), (false, true), "only its blanks are, and nothing of it comes after");
    assert_eq!(of("", pieces, 0, 0), (false, true));
    assert_eq!(of("(#set! injection.combined)", pieces, 8, 8), (true, true), "between its pieces");
    assert_eq!(of("(#set! injection.combined)", pieces, 16, 16), (true, true), "below the last one");
    assert_eq!(of(r#"(#set! injection.combined "lines")"#, pieces, 8, 8), (false, false));
}

#[test]
fn a_text_of_one_piece_ends_with_it() {
    let source = r#"((string_content) @injection.content (#set! injection.language "json"))"#;
    let known = languages(&[&language("lua", &[("injections", source)]), &language("json", &[])]);
    let (_, syntax) = fresh("x = '[1,' y = 3", "lua", &known);

    assert_eq!(syntax.ends_before(12, 12), Vec::<usize>::new());
}

#[test]
fn a_pattern_combined_by_its_parent_reads_what_one_node_has_as_one_text() {
    let source = r#"((arguments (number) @injection.content) (#set! injection.language "json") (#set! injection.combined "parent"))"#;
    let lua = language("lua", &[("injections", source)]);
    let (_, syntax) = fresh("f(1, 2) g(3)", "lua", &languages(&[&lua, &language("json", &[])]));

    assert_eq!(layers(&syntax), [("json".into(), vec![(2, 3), (5, 6)]), ("json".into(), vec![(10, 11)])]);
}

#[test]
fn a_pattern_combined_by_a_kind_reads_what_a_node_of_that_kind_has_as_one_text() {
    let source = r#"((string_content) @injection.content (#set! injection.language "json") (#set! injection.combined "arguments"))"#;
    let lua = language("lua", &[("injections", source)]);
    let (_, syntax) = fresh("f('[1,', '2]') x = '3'", "lua", &languages(&[&lua, &language("json", &[])]));

    assert_eq!(layers(&syntax), [("json".into(), vec![(3, 6), (10, 12)]), ("json".into(), vec![(20, 21)])]);
}

#[test]
fn what_stands_for_a_word_is_beside_a_text_over_what_an_escape_around_leaves_out() {
    let outer = r#"
((string_content) @injection.content (#set! injection.language "inner"))
(escape_sequence) @injection.escape"#;
    let inner = r#"
((string_content) @injection.content (#set! injection.language "last"))
(escape_sequence) @injection.word"#;
    let mut known = languages(&[&language("lua", &[("injections", outer)])]);

    known.insert("inner".into(), Some(language("lua", &[("injections", inner)])));
    known.insert("last".into(), Some(language("lua", &[("folds", "(assignment_statement) @a")])));

    let (text, syntax) = fresh(r#"a = "b = 'c = \\n'""#, "lua", &known);

    assert_eq!(captures(&syntax, &text, "folds"), [r"a:c = \\n"]);
}

#[test]
fn an_escape_of_an_escape_is_what_both_stand_for() {
    let source = r#"
((string_content) @injection.content (#set! injection.language "inner"))
(escape_sequence) @injection.escape"#;
    let mut known = languages(&[&language("lua", &[("injections", source)])]);

    known.insert("inner".into(), Some(language("lua", &[("injections", source), ("folds", "(string) @a")])));

    let (text, syntax) = fresh(r#"a = "b = 'c = \\\"x\\\"'""#, "lua", &known);

    assert_eq!(captures(&syntax, &text, "folds"), [r#"a:'c = \\\"x\\\"'"#, r#"a:"x\\\""#]);
}

#[test]
fn an_escape_is_what_it_stands_for() {
    let source = r#"
(escape_sequence) @injection.escape
((string_content) @injection.content (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", source)]);
    let known = languages(&[&lua, &language("json", &[("folds", "(string) @a")])]);
    let (text, syntax) = fresh(r#"x = "[\"a\"]""#, "lua", &known);

    assert_eq!(layers(&syntax), [("json".into(), vec![(5, 6), (7, 8), (8, 9), (10, 11), (11, 12)])]);
    assert_eq!(captures(&syntax, &text, "folds"), [r#"a:"a\""#]);
}

#[test]
fn a_word_is_read_as_a_name_and_painted_by_the_language_around() {
    let source = r#"
(escape_sequence) @injection.word
((string_content) @injection.content (#set! injection.language "html"))"#;
    let lua = language("lua", &[("injections", source), ("highlights", "(escape_sequence) @escape")]);
    let html = language("html", &[("folds", "(element) @tag"), ("highlights", "(tag_name) @name")]);
    let known = languages(&[&lua, &html]);
    let (text, syntax) = fresh(r"x = '<\n>1</\n><b\t>' y = '\n'", "lua", &known);

    assert_eq!(layers(&syntax)[0].1, vec![(5, 6), (6, 8), (8, 12), (12, 14), (14, 17), (17, 19), (19, 20)]);
    assert_eq!(layers(&syntax).len(), 1, "a word alone is no text");
    assert_eq!(captures(&syntax, &text, "folds")[0], r"tag:<\n>1</\n>");
    assert_eq!(
        captures(&syntax, &text, "highlights"),
        [r"escape:\n", r"escape:\n", r"name:b\t", r"escape:\t", r"escape:\n"]
    );
}

#[test]
fn a_break_starts_a_line_of_the_text_it_is_before() {
    let source = r#"
(string start: _ @injection.break)
((string_content) @injection.content (#set! injection.language "lua") (#set! injection.combined))"#;
    let lua = language("lua", &[("injections", source), ("folds", "(function_call) @call")]);
    let (text, syntax) = fresh("t = { 'x = 1 --', 'f(2)' }", "lua", &languages(&[&lua]));

    assert_eq!(layers(&syntax)[0].1, vec![(6, 7), (7, 15), (18, 19), (19, 23)]);
    assert_eq!(captures(&syntax, &text, "folds"), ["call:f(2)"]);
    assert_eq!(syntax.layers[1].stretches.without_breaks(6, 19), (7, 18), "a break is of nobody");
}

#[test]
fn a_break_is_no_line_for_a_filter() {
    let source = r#"
(string start: _ @injection.break)
((string_content) @injection.content (#set! injection.language "lua") (#set! injection.combined))"#;
    let filtered = "((function_call) @call (#not-first-on-line? @call) (#one-line? @call))";
    let lua = language("lua", &[("injections", source), ("folds", filtered)]);
    let (text, syntax) = fresh("t = { 'x = 1 --', 'f(2)' }", "lua", &languages(&[&lua]));

    assert_eq!(captures(&syntax, &text, "folds"), ["call:f(2)"]);
}

#[test]
fn a_word_alone_on_its_line_is_a_break_where_the_language_says_so() {
    let source = r#"
(entity) @injection.word
((text) @injection.content (#set! injection.language "lua") (#set! injection.combined))"#;
    let html = language("html", &[("injections", source)]);
    let names = ("folds", "(identifier) @name");
    let says = language("lua", &[names, ("injections", r#"((chunk) (#set! injection.alone "break"))"#)]);
    let not = language("lua", &[names]);
    let read = |lua| {
        let (text, syntax) = fresh("<b>x = 1\n&lt;\ny =&gt;</b>", "html", &languages(&[&html, lua]));

        captures(&syntax, &text, "folds")
    };

    assert_eq!(read(&says), ["name:x", "name:y", "name:&gt;"]);
    assert!(read(&not)[1].starts_with("name:&lt;"));
}

#[test]
fn a_word_is_a_capital_where_the_language_says_so() {
    let source = r#"
(escape_sequence) @injection.word
((string_content) @injection.content (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", source)]);
    let json = language("json", &[("injections", r#"((document) (#set! injection.word "capital"))"#)]);
    let (_, syntax) = fresh(r"x = '1\n2'", "lua", &languages(&[&lua, &json]));

    assert!(syntax.layers[1].stretches.kind(6, 8) == Some(As::Word(Word::Capital)));
}

#[test]
fn each_language_reads_a_word_its_own_way() {
    let words = r#"
(escape_sequence) @injection.word
((string_content) @injection.content (#set! injection.language "html"))"#;
    let texts = r#"
((document) (#set! injection.word "capital"))
((text) @injection.content (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", words)]);
    let html = language("html", &[("injections", texts)]);
    let (_, syntax) = fresh(r"x = 'a\nb'", "lua", &languages(&[&lua, &html, &language("json", &[])]));

    assert!(syntax.layers[1].stretches.kind(6, 8) == Some(As::Word(Word::Capital)));
    assert!(syntax.layers[2].stretches.kind(6, 8) == Some(As::Word(Word::Name)));
}

#[test]
fn the_blanks_between_a_text_and_what_stands_for_a_word_are_of_the_text() {
    let source = r#"
(number) @injection.word
((identifier) @injection.content (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", source)]);
    let (_, syntax) = fresh("return a  1", "lua", &languages(&[&lua, &language("json", &[])]));

    assert!(syntax.layers[1].stretches.kind(8, 10) == Some(As::Text));
    assert!(syntax.layers[1].stretches.kind(10, 11) == Some(As::Word(Word::Name)));
}

#[test]
fn a_capture_is_of_its_node_wherever_an_offset_leaves_it() {
    let injections = r#"((string content: (_) @injection.content) (#set! injection.language "lua"))"#;
    let folds = r#"((arguments "(" @open . (string)) (#offset! @open 0 2 0 3))"#;
    let lua = language("lua", &[("injections", injections), ("folds", folds)]);
    let (text, syntax) = fresh("f('g()')", "lua", &languages(&[&lua]));

    assert_eq!(captures(&syntax, &text, "folds"), ["open:g("]);
}

#[test]
fn a_sign_a_recovery_made_up_stands_for_nothing() {
    let source = r#"
(arguments ")" @injection.word)
((arguments (identifier) @injection.content) (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", source)]);
    let (_, syntax) = fresh("f(a", "lua", &languages(&[&lua, &language("json", &[])]));

    assert!(syntax.layers[1].stretches.ranges.len() == 1);
}

#[test]
fn of_two_patterns_that_say_what_a_node_stands_for_the_later_one_does() {
    let source = r#"
(escape_sequence) @injection.word
((escape_sequence) @injection.break (#eq? @injection.break "\\n"))
((string_content) @injection.content (#set! injection.language "lua"))"#;
    let lua = language("lua", &[("injections", source), ("folds", "(identifier) @name")]);
    let (text, syntax) = fresh(r"x = 'a\nb = c\t'", "lua", &languages(&[&lua]));

    assert_eq!(captures(&syntax, &text, "folds"), ["name:x", "name:a", "name:b", r"name:c\t"]);
}

#[test]
fn a_pattern_combined_by_lines_reads_the_ones_that_follow_one_another_with_their_breaks() {
    let source = r#"((comment_content) @injection.content (#set! injection.language "json") (#set! injection.combined "lines"))"#;
    let lua = language("lua", &[("injections", source), ("highlights", "(comment_content) @doc")]);
    let known = languages(&[&lua, &language("json", &[("folds", "(array) @a")])]);
    let (text, syntax) = fresh("-- [1,\n-- 2]\n\n-- [3]", "lua", &known);

    assert_eq!(layers(&syntax), [("json".into(), vec![(2, 7), (9, 13)]), ("json".into(), vec![(16, 20)])]);
    assert_eq!(captures(&syntax, &text, "folds"), ["a:[1,\n-- 2]", "a:[3]"]);
    assert_eq!(captures(&syntax, &text, "highlights").len(), 3, "what has it whole is about it");
}

#[test]
fn a_layer_has_layers_and_a_language_inside_itself_ends() {
    let lua = r#"((string_content) @injection.content (#set! injection.language "json"))"#;
    let json = r#"((string_content) @injection.content (#set! injection.language "lua"))"#;
    let known = languages(&[&language("lua", &[("injections", lua)]), &language("json", &[("injections", json)])]);
    let (_, syntax) = fresh(r#"x = '["y = 1"]'"#, "lua", &known);

    assert_eq!(layers(&syntax), [("json".into(), vec![(5, 14)]), ("lua".into(), vec![(7, 12)])]);
    assert_eq!(syntax.layers[2].depth, 2);

    let itself = r#"
((document) @injection.content (#set! injection.language "json") (#set! injection.include-children))"#;
    let (_, syntax) = fresh("[1]", "json", &languages(&[&language("json", &[("injections", itself)])]));

    assert_eq!(syntax.layers.len(), 2);
}

#[test]
fn a_template_is_read_with_what_it_writes() {
    let source = r#"
((string_content) @injection.content (#set! injection.language "html") (#set! injection.written))"#;
    let lua = language("lua", &[("injections", source)]);
    let known = languages(&[&lua, &language("html", &[]), &language("json", &[])]);
    let names = |name: &str| -> Vec<String> {
        let (_, syntax) = fresh("x = '[1]'", name, &known);

        syntax.layers.iter().map(|layer| layer.name.clone()).collect()
    };

    assert_eq!(names("lua"), ["lua", "html"]);
    assert_eq!(names("json+lua"), ["lua", "json"]);
}

#[test]
fn a_word_is_a_number_where_the_language_says_so() {
    let source = r#"
(escape_sequence) @injection.word
((string_content) @injection.content (#set! injection.language "json"))"#;
    let lua = language("lua", &[("injections", source)]);
    let json = language("json", &[("injections", r#"((document) (#set! injection.word "number"))"#)]);
    let (_, syntax) = fresh(r"x = '1\n2'", "lua", &languages(&[&lua, &json]));

    assert!(syntax.layers[1].stretches.kind(6, 8) == Some(As::Word(Word::Number)));
}

#[test]
fn a_block_of_a_template_is_around_what_it_writes() {
    let source = r#"
((string_content) @injection.content
  (#set! injection.combined)
  (#set! injection.language "json")
  (#set! injection.written))"#;
    let lua = language("lua", &[("injections", source)]);
    let html = language("html", &[("injections", r#"((document) (#set! injection.block "element"))"#)]);
    let known = languages(&[&lua, &language("json", &[]), &html]);
    let text = "x = '[1]' y = '[2]'";
    let (_, syntax) = fresh(text, "lua", &known);

    assert!(syntax.writes(0, 4, 6));
    assert!(!syntax.writes(0, 0, 4));
    assert!(!syntax.writes(1, 4, 6));
    assert!(syntax.starts_a_tag(8));
    assert!(!syntax.starts_a_tag(9));
    assert!(!syntax.starts_a_tag(5));
    assert!(!syntax.is_among_elements(0));

    let (_, syntax) = fresh(text, "html+lua", &known);

    assert!(syntax.is_among_elements(0));
}
