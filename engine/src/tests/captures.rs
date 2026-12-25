use super::{captures, fresh, language, languages};

#[test]
fn captures_come_as_they_are_painted_the_outer_first_and_the_later_pattern_last() {
    let lua = language(
        "lua",
        &[("highlights", "(function_call name: (identifier) @call) (identifier) @name (function_call) @whole")],
    );
    let (text, syntax) = fresh("f(x)", "lua", &languages(&[&lua]));

    assert_eq!(captures(&syntax, &text, "highlights"), ["whole:f(x)", "call:f", "name:f", "name:x"]);
}

#[test]
fn a_range_answers_what_touches_it_and_its_whole_match() {
    let lua = language("lua", &[("folds", "(function_call name: (_) @name arguments: (_) @args)")]);
    let (text, syntax) = fresh("f(x)\ng(y)\nh(z)", "lua", &languages(&[&lua]));
    let found = syntax.captures(&text, "folds", 7, 8);
    let places: Vec<_> = found.iter().map(|c| (c.name, c.from, c.to)).collect();

    assert_eq!(places, [("name", 5, 6), ("args", 6, 9)]);
    assert!(syntax.captures(&text, "folds", 4, 5).is_empty());
    assert_eq!(found[0].group, found[1].group);
    assert!(syntax.captures(&text, "nothing", 0, 14).is_empty());
}

#[test]
fn what_set_said_comes_with_its_capture() {
    let source = r#"((function_call name: (_) @a arguments: (_) @b) (#set! role "call") (#set! @b deep))"#;
    let lua = language("lua", &[("folds", source)]);
    let (text, syntax) = fresh("f(x)", "lua", &languages(&[&lua]));
    let found = syntax.captures(&text, "folds", 0, 4);

    assert_eq!(found[0].settings, [("role", Some("call"))]);
    assert_eq!(found[1].settings, [("role", Some("call")), ("deep", None)]);
}

#[test]
fn every_filter_keeps_what_it_says_and_its_not_the_rest() {
    let text = "f(1)\nlocal t = { g(2),\n  3 }";
    let cases = [
        (r#"((number) @n (#has-parent? @n arguments))"#, vec!["n:1", "n:2"]),
        (r#"((number) @n (#not-has-parent? @n arguments))"#, vec!["n:3"]),
        (r#"((number) @n (#has-ancestor? @n table_constructor))"#, vec!["n:2", "n:3"]),
        (r#"((number) @n (#not-has-ancestor? @n table_constructor))"#, vec!["n:1"]),
        (r#"((field value: (_) @v) (#kind-eq? @v number string))"#, vec!["v:3"]),
        (r#"((field value: (_) @v) (#not-kind-eq? @v number))"#, vec!["v:g(2)"]),
        (r#"((arguments) @a (#one-line? @a))"#, vec!["a:(1)", "a:(2)"]),
        (r#"((table_constructor) @a (#one-line? @a))"#, vec![]),
        (r#"((function_call) @f (#held-by? @f table_constructor))"#, vec!["f:g(2)"]),
        (r#"((table_constructor) @t (#breaks-in? @t table_constructor))"#, vec!["t:{ g(2),\n  3 }"]),
        (r#"((_) @t (#breaks-in? @t arguments))"#, vec![]),
        (r#"((table_constructor) @t (#breaks-in? @t))"#, vec!["t:{ g(2),\n  3 }"]),
        (r#"((arguments) @a (#outermost? @a))"#, vec!["a:(1)", "a:(2)"]),
        (r#"((arguments) @a (#not-outermost? @a))"#, vec![]),
        (r#"((variable_declaration) @a (#breaks-first-in? @a table_constructor))"#, vec!["a:local t = { g(2),\n  3 }"]),
        (r#"((variable_declaration) @a (#breaks-first-in? @a arguments))"#, vec![]),
        (r#"((arguments) @a (#breaks-first-in? @a arguments))"#, vec![]),
        (r#"((number) @n (#first-on-line? @n))"#, vec!["n:3"]),
        (r#"((number) @n (#not-first-on-line? @n))"#, vec!["n:1", "n:2"]),
        (r#"((table_constructor (field) @f) @_t (#same-line? @f @_t))"#, vec!["f:g(2)"]),
        (r#"((function_call name: (_) @n arguments: (_) @_a) (#next-to? @n @_a))"#, vec!["n:f", "n:g"]),
        (r#"((assignment_statement (_) @v . (_) @_e) (#next-to? @v @_e))"#, vec![]),
        (r#"((assignment_statement (_) @v . (_) @_e) (#not-next-to? @v @_e))"#, vec!["v:t"]),
        (r#"((table_constructor (field) @f) @_t (#not-same-line? @f @_t))"#, vec!["f:3"]),
        (r#"((number) @n (#any-of? @n "1" "3"))"#, vec!["n:1", "n:3"]),
        (r#"((number) @n (#not-match? @n "[12]"))"#, vec!["n:3"]),
        (r#"((table_constructor) @t (#offset! @t 0 2 -1 11))"#, vec!["t:g(2)"]),
        (r#"((table_constructor) @t (#offset! @t 1 -100 0 0))"#, vec!["t:  3 }"]),
    ];

    for (source, expected) in cases {
        let lua = language("lua", &[("folds", source)]);
        let (text, syntax) = fresh(text, "lua", &languages(&[&lua]));

        assert_eq!(captures(&syntax, &text, "folds"), expected, "{source}");
    }
}
