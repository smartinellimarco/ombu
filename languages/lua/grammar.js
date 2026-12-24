// The operators that other dialects have: `a?.b`, `a?(b)` and `a += 1` of LuaLS, and `!a && b != c` and `continue`
// of Garry's Mod.
const COMPARE = 3;
const AND = 2;
const OR = 1;
const UNARY = 11;

module.exports = grammar(upstream, {
  name: "lua",

  conflicts: ($, original) => original.concat([[$.continue_statement, $._contextual_keyword]]),

  rules: {
    // `{ "a/b.nvim", opts = {} }` alone is what the docs of a plugin say of its configuration
    chunk: $ =>
      seq(
        optional($.hash_bang_line),
        repeat(choice($.statement, seq($.table_constructor, optional(",")))),
        optional($.return_statement),
      ),

    statement: ($, original) => choice(original, $.continue_statement),

    continue_statement: $ => "continue",

    _contextual_keyword: $ => choice("global", "continue"),

    assignment_statement: ($, original) =>
      choice(
        original,
        seq(
          alias($._variable_assignment_varlist, $.variable_list),
          field("operator", choice("+=", "-=", "*=", "/=", "%=", "^=", "..=", "||=", "&&=")),
          alias($._variable_assignment_explist, $.expression_list),
        ),
      ),

    bracket_index_expression: $ =>
      seq(field("table", $._prefix_expression), optional("?"), "[", field("field", $.expression), "]"),

    dot_index_expression: $ =>
      seq(field("table", $._prefix_expression), choice(".", "?."), field("field", $.identifier)),

    method_index_expression: $ =>
      seq(field("table", $._prefix_expression), choice(":", "?:"), field("method", $.identifier)),

    function_call: $ =>
      seq(
        field("name", choice($._prefix_expression, $.method_index_expression)),
        optional("?"),
        field("arguments", $.arguments),
      ),

    binary_expression: ($, original) =>
      choice(
        original,
        ...[["||", OR], ["&&", AND], ["!=", COMPARE]].map(([operator, precedence]) =>
          prec.left(
            precedence,
            seq(field("left", $.expression), field("operator", operator), field("right", $.expression)),
          ),
        ),
      ),

    unary_expression: ($, original) =>
      choice(original, prec.left(UNARY, seq(field("operator", "!"), field("operand", $.expression)))),

    // Upstream lets `?` and `!` in
    identifier: $ => /[^\p{Control}\s+\-*/%^#&~|<>=(){}\[\];:,.\\'"\d?!][^\p{Control}\s+\-*/%^#&~|<>=(){}\[\];:,.\\'"?!]*/,
  },
});
