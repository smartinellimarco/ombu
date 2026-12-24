// What was typed after a prompt, and what was printed under it. `prompts` says what each one looks like: how
// its line starts, how what is typed there goes on in the next one, and what is typed.

const a_break = /\r?\n/;

const session = prompts => ({
  source_file: $ => repeat(choice(...Object.keys(prompts).map(name => $[name]), $._printed, a_break)),

  _printed: $ => prec.right(seq($.output, optional(a_break))),

  ...Object.fromEntries(
    Object.entries(prompts).flatMap(([name, { start, goes_on, typed }]) => {
      const more = `_${name}_more`;
      const line = ($, prompt) =>
        prec.right(
          seq(alias(prompt, $.prompt), optional(alias(typed, $.command)), optional(a_break), optional($[more])),
        );

      return [
        [name, $ => line($, token(prec(1, start)))],
        [more, $ => line($, token(prec(2, goes_on)))],
      ];
    }),
  ),

  // After the others: what is typed can be any line too
  output: _ => /[^\r\n]+/,
});
