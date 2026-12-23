// Theirs takes a whole `"$page.title"` as text. In quotes, what starts with a `$` is Scripty.
// https://zine-ssg.io/docs/superhtml/scripty/
module.exports = grammar(upstream, {
  name: "superhtml",

  rules: {
    quoted_attribute_value: $ =>
      choice(
        seq('"', optional(choice($._expression, alias(/([^"$]|\$[^A-Za-z_"])[^"]*|\$/, $.attribute_value))), '"'),
        seq("'", optional(choice($._expression, alias(/([^'$]|\$[^A-Za-z_'])[^']*|\$/, $.attribute_value))), "'"),
      ),

    _expression: $ => choice($.variable, $.field, $.call),

    variable: _ => token(seq("$", /[A-Za-z_]\w*/)),

    field: $ => seq($._expression, ".", field("name", $.identifier)),

    call: $ => seq($._expression, ".", field("method", $.identifier), $.arguments),

    arguments: $ => seq("(", optional(seq($._argument, repeat(seq(",", $._argument)), optional(","))), ")"),

    _argument: $ => choice($._expression, $.string, $.integer, $.float, $.boolean),

    identifier: _ => /[A-Za-z_]\w*[?!]?/,

    string: $ =>
      choice(
        seq("'", repeat(choice($.escape_sequence, token.immediate(prec(1, /[^'\\]+/)))), "'"),
        seq('"', repeat(choice($.escape_sequence, token.immediate(prec(1, /[^"\\]+/)))), '"'),
      ),

    escape_sequence: _ => token.immediate(/\\./),

    integer: _ => /-?\d+/,

    float: _ => /-?\d+\.\d+/,

    boolean: _ => choice("true", "false"),
  },
});
