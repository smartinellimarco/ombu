// inherits: _vim

const vim9_block = $ => alias($._vim9_block, $.vim9_block);

module.exports = grammar(upstream, {
  name: "vim",

  externals,

  extras: $ => [/[ \t\r]/, $.line_continuation, $.line_continuation_comment],

  rules: {
    ...both,

    binary_operation: binary_operation([".", ".."]),

    ternary_expression: ternary_expression(() => ":"),

    // What only Vim has. The ones of a class are for the scripts of Vim 9, and an error in the ones of before.
    command: ($, original) =>
      prec.right(
        choice(
          original,
          command_of($, choice(...ONLY_IN_VIM.map(name => $[name])), rest_of_line($)),
          vim9_block($),
        ),
      ),

    command_statement: command_statement(vim9_block),

    parameters: $ => {
      const lines = repeat($._newline);
      const one = choice($.identifier, $.default_parameter, $.spread);

      return seq(
        "(",
        lines,
        optional(seq(one, repeat(seq(",", lines, one)), optional(","), lines)),
        ")",
      );
    },
  },
});
