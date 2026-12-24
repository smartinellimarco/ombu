module.exports = grammar(upstream, {
  name: "nu",

  conflicts: ($, original) => original.concat([[$.ctrl_if]]),

  rules: {
    // `else` can start the line after the `}`
    ctrl_if: ($, original) => {
      const [otherwise] = original.members[3].members;

      return seq(...original.members.slice(0, 3), optional(seq(optional($._repeat_newline), otherwise)));
    },

    // `--name: string (-n)`, `--stage@"nu stages"`
    parameter: ($, original) => {
      const [, kinds, end] = original.members;

      return seq(
        choice($._param_name, field("param_long_flag", $.param_long_flag)),
        optional(field("completion", $.param_completer)),
        repeat(choice(kinds.content, field("flag_capsule", $.flag_capsule))),
        end,
      );
    },

    // `jsonpath={.spec.containers[*].name}` is one word
    _bare_word_quoted: (_, original) =>
      token.immediate(
        choice(
          original.content,
          /\{([^{}\n]|\{[^{}\n]*\})*\}/,
          /\[([^\[\]\n]|\[[^\[\]\n]*\])*\]/,
        ),
      ),

    // `$"(# a comment)"`
    expr_interpolated: ($, original) =>
      choice(original, seq("(", alias(token.immediate(/#[^)\n]*/), $.comment), ")")),
  },
});
