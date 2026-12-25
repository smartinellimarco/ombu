// https://spec.dart.dev
module.exports = grammar(upstream, {
  name: "dart",

  conflicts: ($, original) =>
    original.concat([
      [$._expression, $.cascade_expression],
      [$.postfix_expression, $._selected],
      [$._postfix_expression, $._selected],
      [$._postfix_expression, $.selector_expression],
    ]),

  rules: {
    mixin_declaration: $ =>
      seq(
        optional($._metadata),
        optional($.base),
        $.mixin,
        $.identifier,
        optional($.type_parameters),
        optional($.on_clause),
        optional($.interfaces),
        choice($.class_body, $._semicolon),
      ),
    on_clause: $ => seq("on", $._type_not_void_list),

    // A sign of its own, that is in the tree also in what isn't whole yet
    additive_operator: $ => choice("+", "-"),

    // `a && b || c && d`
    logical_or_expression: $ => prec.left(5, seq($._real_expression, $.logical_or_operator, $._real_expression)),
    logical_and_expression: $ => prec.left(6, seq($._real_expression, $.logical_and_operator, $._real_expression)),
    if_null_expression: $ =>
      prec.left(4, seq(field("first", $._real_expression), "??", field("second", $._real_expression))),

    // `() => a..b()`
    cascade_section: ($, original) => prec.right(2, original.content),
    cascade_expression: $ => prec.left(seq($._real_expression, repeat1($.cascade_section))),
    _expression: ($, original) => choice(...original.members.slice(0, -1), $._real_expression, $.cascade_expression),
    // `a.b(c)` is `a.b` with a `(c)`, each part around the one before it: what is cut in a chain can be told
    selector_expression: $ => prec.left(seq($._selected, $.selector)),
    _selected: $ => choice($._primary, $.constructor_invocation, $.selector_expression),
    _postfix_expression: $ => choice($._primary, $.selector_expression, $.postfix_expression),
    postfix_expression: $ =>
      prec.right(choice(seq($.assignable_expression, $.postfix_operator), $.constructor_invocation)),
    assignable_expression: ($, original) =>
      choice(seq($._selected, $._assignable_selector_part), original.members[1], ...original.members.slice(3)),
    _assignable_selector_part: $ => $._assignable_selector,

    // What documents shows statements, a static method, an expression with no `;` or some arguments
    program: ($, original) =>
      seq(
        ...original.members.slice(0, -1),
        repeat(choice($._top_level_definition, $._loose_statement)),
        optional($._loose_code),
      ),
    _loose_statement: $ =>
      choice(
        $.for_statement,
        $.while_statement,
        $.do_statement,
        $.switch_statement,
        $.if_statement,
        $.try_statement,
        $.return_statement,
        $.yield_statement,
        $.yield_each_statement,
        $.assert_statement,
        $.expression_statement,
        seq($.pattern_variable_declaration, $._semicolon),
        seq(optional($._metadata), alias($._static_method, $.method_signature), $.function_body),
      ),
    _static_method: $ =>
      seq($._static, choice($.function_signature, $.getter_signature, $.setter_signature)),
    _loose_code: $ => choice(prec.right(1, $._expression), $._argument_list),
  },
});
