// What the grammar of upstream has not: the operators of a selector that ends in one, and the separators that
// PlusCal lets be where they separate nothing.
module.exports = grammar(upstream, {
  name: "tlaplus",

  conflicts: ($, original) => original.concat([[$.pcal_c_either, $._pcal_c_ors], [$.pcal_c_if]]),

  rules: {
    mod: $ => choice("%", "\\mod"),

    // Op!Foo!@!++ is an operator, as an argument
    _op_or_expr: ($, original) => choice(original, alias($.prefixed_symbol, $.prefixed_op)),

    prefixed_symbol: $ =>
      seq(
        field("prefix", $.subexpr_prefix),
        field("op", choice($.infix_op_symbol, $.postfix_op_symbol, $.prefix_op_symbol)),
      ),

    // The definitions of a LET are a column, and its IN isn't in it
    let_in: $ =>
      prec("0-0", seq("LET", field("definitions", $.let_definitions), "IN", field("expression", $._expr))),
    let_definitions: $ =>
      repeat1(choice($.operator_definition, $.function_definition, $.module_definition, $.recursive_declaration)),

    // What an ASSUME assumes is a column too
    assume_prove: $ =>
      seq("ASSUME", field("assumption", $.assumptions), "PROVE", field("conclusion", $._expr)),
    assumptions: $ => {
      const one = choice($._expr, $.new, $.inner_assume_prove);
      return seq(one, repeat(seq(",", one)));
    },

    // either { a } ; or { b }
    pcal_c_either: $ => seq("either", $._pcal_c_stmt, $._pcal_c_ors),
    _pcal_c_ors: $ =>
      choice(
        seq(optional(";"), "or", $._pcal_c_stmt),
        // An `or` is of the nearest `either`
        seq(prec(1, seq($._pcal_c_ors, "or")), $._pcal_c_stmt),
        seq($._pcal_c_ors, ";", "or", $._pcal_c_stmt),
      ),

    // if (a) { b } ; else { c }
    pcal_c_if: $ =>
      choice(
        $._pcal_c_then,
        // An `else` is of the nearest `if`
        seq(prec(1, seq($._pcal_c_then, "else")), $._pcal_c_stmt),
        seq($._pcal_c_then, ";", "else", $._pcal_c_stmt),
      ),
    _pcal_c_then: $ => seq("if", "(", $._expr, ")", $._pcal_c_stmt),

    // --algorithm A { fair { … } }
    _pcal_c_algorithm: $ =>
      seq(
        $.pcal_algorithm_start,
        field("name", $.identifier),
        "{",
        optional($.pcal_var_decls),
        optional(alias($.pcal_c_definitions, $.pcal_definitions)),
        repeat(alias($.pcal_c_macro, $.pcal_macro)),
        repeat(alias($.pcal_c_procedure, $.pcal_procedure)),
        choice(
          seq(optional(seq("fair", optional("+"))), alias($.pcal_c_algorithm_body, $.pcal_algorithm_body)),
          repeat1(alias($.pcal_c_process, $.pcal_process)),
        ),
        "}",
        $._notify_pcal_algorithm_end,
      ),

    // goto "Done"
    pcal_goto: $ => seq("goto", field("statement", choice($.identifier, $.string))),

    // variables a = 0, b = 1, {
    pcal_var_decls: $ =>
      seq(
        choice("variable", "variables"),
        $.pcal_var_decl,
        repeat(seq(choice(";", ","), $.pcal_var_decl)),
        optional(choice(";", ",")),
      ),
    pcal_proc_var_decls: $ =>
      seq(
        choice("variable", "variables"),
        $.pcal_proc_var_decl,
        repeat(seq(choice(";", ","), $.pcal_proc_var_decl)),
        optional(choice(";", ",")),
      ),

    // `--algorithm <Name>` in the prose of a comment starts none
    block_comment_text: ($, original) =>
      prec.right(repeat1(choice(original.content.content, token(prec(2, /--(fair[ \t]+)?algorithm[ \t]*[^A-Za-z_0-9 \t\r\n(*]/))))),
  },
});
