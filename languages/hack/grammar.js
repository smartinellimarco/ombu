const immediate = (rule, level = 1) => token.immediate(prec(level, rule));

const list = (rule) => seq(rule, repeat(seq(",", rule)), optional(","));

module.exports = grammar(upstream, {
  name: "hack",

  conflicts: ($, original) => original.concat([
    [$._expression, $.type_specifier, $.collection, $.function_pointer, $._called],
    [$._expression, $.type_specifier, $._called],
    [$.type_specifier, $.array, $._called],
    [$._expression, $.function_pointer, $._called],
    [$._expression, $.collection, $.function_pointer, $._called],
    [$.array, $._called],
    [$._expression, $._called],
  ]),

  rules: {
    script: $ => seq(optional($.shebang), optional($.hh_tag), repeat($._statement)),

    shebang: _ => /#![^\n]*/,

    hh_tag: _ => /<\?[hH][hH]/,

    string: $ =>
      choice(
        seq("'", repeat(choice($._single_text, alias($._single_escape, $.escape_sequence))), token.immediate("'")),
        seq('"', repeat(choice($._double_text, $.escape_sequence, $._interpolation)), token.immediate('"')),
      ),

    _single_text: _ => choice(immediate(/[^'\\]+/), token.immediate("\\")),

    _double_text: _ => choice(immediate(/[^"\\${]+/), token.immediate(/[\\${]/)),

    _single_escape: _ => immediate(/\\[\\']/),

    escape_sequence: _ => immediate(/\\([\\'"$abefnrtv]|[0-7]{1,3}|x[0-9a-fA-F]{1,2}|u\{[0-9a-fA-F]+\})/),

    // "$a[0] $b->c {$d->e()}"
    _interpolation: $ =>
      choice(
        alias($._text_variable, $.variable),
        alias($._text_subscript, $.subscript_expression),
        alias($._text_selection, $.selection_expression),
        $.embedded_braced_expression,
      ),

    _text_variable: _ => immediate(/\$[a-zA-Z_\x80-\xff][a-zA-Z0-9_\x80-\xff]*/),

    _text_subscript: $ =>
      seq(
        alias($._text_variable, $.variable),
        alias(immediate("[", 2), "["),
        choice($.integer, $.variable, $.identifier),
        "]",
      ),

    _text_selection: $ =>
      seq(
        alias($._text_variable, $.variable),
        field("selection_operator", alias(immediate("->", 2), "->")),
        alias(token.immediate(/[a-zA-Z_\x80-\xff][a-zA-Z0-9_\x80-\xff]*/), $.identifier),
      ),

    // What is called is a name, and an `await` goes around it: `await f<int>()`.
    call_expression: $ =>
      prec.left(21, seq(field("function", $._called), optional(prec.dynamic(1, $.type_arguments)), $.arguments)),

    _called: $ => choice($._variablish, $._collection_type, $.lambda_expression),

    // <<Memoize>> async { }
    awaitable_expression: ($, original) => seq(optional($.attribute_modifier), original),

    anonymous_function_expression: ($, original) => seq(optional($.attribute_modifier), original),

    _anonymous_function_use_clause: $ => seq("use", "(", optional(list($.variable)), ")"),

    // Sql`$a + ${$b}`
    expression_tree: $ =>
      prec(-1, seq(field("visitor", $.identifier), "`", optional(choice($._expression, repeat1($._statement))), "`")),

    splice: $ => seq("${", $._expression, "}"),

    _expression: ($, original) => choice(original, $.splice, $.nameof_expression),

    // function f(readonly (int, mixed...) $a)
    type_specifier: ($, original) => seq(optional($.readonly_modifier), original),

    readonly_modifier: _ => "readonly",

    tuple_type_specifier: $ =>
      seq(repeat($._type_modifier), "(", list(seq($._type, optional($.variadic_modifier))), ")"),

    // function f<T as (mixed...)>(... T $a)
    parameter: ($, original) => {
      original.members[4] = optional(seq($.variadic_modifier, optional(field("type", $._type))));
      return original;
    },

    nameof_expression: $ => prec(20, seq("nameof", choice($.qualified_identifier, $.scope_identifier))),
  },
});
