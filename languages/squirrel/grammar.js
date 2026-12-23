// The rules follow the parser of the language:
// https://github.com/albertodemichelis/squirrel/blob/master/squirrel/sqcompiler.cpp

const list = (rule) => seq(rule, repeat(seq(",", rule)));

const end = optional(";");

module.exports = grammar(upstream, {
  name: "squirrel",

  conflicts: $ => [
    [$.const_value, $.expression],
    [$.const_value, $.primary_expression],
  ],

  rules: {
    // A statement can't start with a `{` or a `class` of these.
    _value: $ => choice($.expression, $.table, $.class_expression),

    expression_statement: $ => prec.right(choice(seq(list($.expression), end), ";")),

    // for (local i = 0, j = 1; i < j; i++, j--)
    for_statement: $ =>
      seq(
        "for",
        "(",
        field("initial", choice($.local_declaration, seq(optional(list($.expression)), ";"))),
        field("condition", optional($.expression)),
        ";",
        field("increment", optional(list($.expression))),
        ")",
        $._statement,
      ),

    switch_statement: $ =>
      seq(
        "switch",
        "(",
        $.expression,
        ")",
        "{",
        repeat(choice($.case_statement, $.default_statement)),
        "}",
      ),

    break: _ => prec.right(seq("break", end)),

    continue: _ => prec.right(seq("continue", end)),

    return: $ => prec.right(seq("return", optional($._value), end)),

    yield: $ => prec.right(seq("yield", optional($._value), end)),

    delete_expression: $ => prec.right(seq("delete", $.expression)),

    local_declaration: $ => prec.right(seq("local", choice($._initz, $.function_declaration), end)),

    _initz: $ =>
      prec.right(seq($.identifier, optional(seq(choice("=", "<-"), $._value)), optional(seq(",", $._initz)))),

    var_statement: $ => prec.right(seq("var", $.identifier, "=", $._value, end)),

    function_declaration: $ =>
      seq(
        "function",
        $.identifier,
        repeat(seq("::", $.identifier)),
        "(",
        optional($.parameters),
        ")",
        optional($.free_variables),
        $._statement,
      ),

    anonymous_function: $ =>
      prec.right(seq("function", "(", optional($.parameters), ")", optional($.free_variables), $._statement)),

    lambda_expression: $ =>
      prec.right(seq("@", "(", optional($.parameters), ")", optional($.free_variables), $._value)),

    // function(a) : (b, c) { }
    free_variables: $ => seq(":", "(", optional(list($.identifier)), ")"),

    parameter: $ => choice(seq($.identifier, optional(seq("=", $._value))), "..."),

    class_declaration: $ =>
      seq("class", choice($.identifier, $.global_variable), repeat(seq(".", $.identifier)), $._class_body),

    class_expression: $ => seq("class", $._class_body),

    _class_body: $ =>
      seq(
        optional(seq("extends", field("parent", choice($.identifier, $.global_variable, $.deref_expression)))),
        optional($.attribute_declaration),
        "{",
        repeat($.member_declaration),
        "}",
      ),

    member_declaration: $ =>
      prec.right(
        seq(
          optional($.attribute_declaration),
          optional("static"),
          choice(
            seq($.identifier, "=", $._value),
            seq("[", $.expression, "]", "=", $._value),
            $.function_declaration,
            seq("constructor", "(", optional($.parameters), ")", optional($.free_variables), $._statement),
          ),
          end,
        ),
      ),

    const_declaration: $ => prec.right(seq("const", $.identifier, "=", $.const_value, end)),

    const_value: ($, original) => choice(original, $.unary_expression),

    unary_expression: $ =>
      choice(
        prec.right(
          13,
          seq(
            field("operator", choice("-", "~", "!", "typeof", "++", "--")),
            field("operand", choice($.expression, $.table)),
          ),
        ),
        prec.left(14, seq(field("operand", $.expression), field("operator", choice("++", "--")))),
      ),

    // A `;` is of the statement.
    binary_expression: ($, original) => {
      for (const operation of original.members) {
        operation.content.members.pop();
        operation.content.members[2] = field("right", choice($.expression, $.table));
      }

      return original;
    },

    ternary_expression: ($, original) => {
      original.content.members[2] = field("consequence", $._value);
      original.content.members[4] = field("alternative", $._value);
      return original;
    },

    assignment_expression: ($, original) => {
      original.content.members[2] = field("right", $._value);
      return original;
    },

    update_expression: ($, original) => {
      original.content.members[2] = field("right", $._value);
      return original;
    },

    table_slot: $ =>
      choice(
        seq($.identifier, "=", $._value),
        seq("[", $.expression, "]", "=", $._value),
        seq(choice($.string, $.verbatim_string, $.integer), ":", $._value),
        $.function_declaration,
      ),

    // f(1 2, 3)
    call_args: $ => seq($._value, repeat(seq(optional(","), $._value))),

    parenthesized_expression: $ => prec(-1, seq("(", list($._value), ")")),

    clone_expression: $ => prec.right(seq("clone", $._value)),

    // [1 2, 3]
    array: $ => prec.right(seq("[", repeat(seq($._value, optional(","))), "]")),

    // The sign of `a -1` is an operator.
    integer: _ => token(choice(/[0-9]+/, /0[xX][0-9A-Fa-f]+/)),

    float: _ => token(choice(/[0-9]+\.[0-9]+([eE][+-]?[0-9]+)?/, /[0-9]+\.?[eE][+-]?[0-9]+/)),

    escape_sequence: _ =>
      token.immediate(seq("\\", choice(/[^xuU0-7]/, /[0-7]{1,3}/, /x[0-9a-fA-F]+/, /[uU][0-9a-fA-F]+/))),
  },
});
