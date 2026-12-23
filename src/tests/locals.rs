use super::{captures, fresh, language, languages};

const LOCALS: &str = r#"
[(chunk) (function_declaration) (function_definition) (do_statement)] @local.scope
(parameters (identifier) @local.definition.parameter)
(variable_declaration (assignment_statement (variable_list (identifier) @local.definition.variable)))
((function_declaration name: (identifier) @local.definition.function) (#set! local.scope "parent"))
(identifier) @local.reference
(field name: (identifier) @_)
"#;

fn painted(text: &str, locals: &str, highlights: &str) -> Vec<String> {
    let lua = language("lua", &[("locals", locals), ("highlights", highlights)]);
    let (text, syntax) = fresh(text, "lua", &languages(&[&lua]));

    captures(&syntax, &text, "highlights")
}

#[test]
fn a_reference_is_painted_as_what_it_was_defined_as() {
    assert_eq!(
        painted("function f(a) g(a, b) end g(a) g(f)", LOCALS, "(arguments (identifier) @name)"),
        ["name:a", "parameter:a", "name:b", "name:a", "name:f", "function:f"]
    );
}

#[test]
fn the_nearest_scope_wins_and_in_it_the_last_definition_before() {
    let text = "local a = 1 local h = function(a) do local a = a g(a) end g(a) end g(a)";

    assert_eq!(
        painted(text, LOCALS, "(arguments (identifier) @name)"),
        ["variable:a", "name:a", "variable:a", "name:a", "parameter:a", "name:a", "variable:a"]
    );
}

#[test]
fn a_later_capture_takes_a_reference_back() {
    assert_eq!(painted("function f(a) t = { a = 1 } end", LOCALS, "(field name: (_) @field)"), ["field:a"]);
}

#[test]
fn a_scope_that_does_not_inherit_ends_the_search() {
    let closed = LOCALS.replace("(function_definition)", "")
        + "\n((function_definition) @local.scope (#set! local.scope-inherits \"false\"))";
    let text = "local a = 1 local h = function() g(a) end g(a)";

    assert_eq!(painted(text, &closed, "(arguments (identifier) @n)"), ["n:a", "n:a", "variable:a"]);
}

#[test]
fn a_pattern_can_ask_for_a_name_that_is_not_local() {
    let highlights = r#"((identifier) @builtin (#eq? @builtin "print") (#is-not? local))"#;

    assert_eq!(painted("print(1) local print = 2 print(3)", "", highlights).len(), 3);
    assert_eq!(
        painted("print(1) local print = 2 print(3)", LOCALS, highlights),
        ["builtin:print", "builtin:print", "variable:print"]
    );
}
