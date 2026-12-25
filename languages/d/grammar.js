const body = ($) => choice($._declaration, $.declaration_block);

// The declarations in braces are a node, as the statements are
module.exports = grammar(upstream, {
  name: "d",

  conflicts: ($, original) => [
    ...original,
    [$._declaration_or_statement, $.declaration_block],
    [$.block_statement, $.declaration_block],
  ],

  rules: {
    _declaration: ($) => choice($._declaration2, seq(repeat1($._attribute), $.declaration_block)),

    declaration_block: ($) => seq("{", repeat($._declaration), "}"),

    conditional_declaration: ($) =>
      seq(
        repeat($._attribute),
        prec.right(
          choice(
            seq($.condition, ":", repeat1($._declaration)),
            seq($.condition, body($)),
            seq($.condition, body($), $.else, choice(body($), seq(":", repeat($._declaration)))),
          ),
        ),
      ),

    pragma_declaration: ($) => seq(repeat($._attribute), $.pragma_expression, choice(";", body($))),

    static_foreach_declaration: ($) =>
      seq(
        $.static,
        $._foreach,
        "(",
        choice(
          seq($.foreach_type, repeat(seq(",", $.foreach_type)), ";", $.expression),
          seq($.foreach_type, ";", $.expression, "..", $.expression),
        ),
        ")",
        body($),
      ),
  },
});
