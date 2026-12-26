const KEYWORDS = [
  "break", "catch", "continue", "delete", "else", "for", "foreach", "function", "global", "if", "in", "limit", "next",
  "probe", "return", "try", "while",
];

// The ones that take the `;` after them: `if (a) b; else c`. See `parse_statement()` of its `parse.cxx`.
const SIMPLE = $ => [
  $.expression_statement,
  $.break_statement,
  $.continue_statement,
  $.return_statement,
  $.next_statement,
  $.delete_statement,
];

module.exports = grammar(upstream, {
  name: "systemtap",

  reserved: {
    global: _ => KEYWORDS,
  },

  rules: {
    _statement: $ =>
      choice(
        prec.right(seq(choice(...SIMPLE($)), optional(";"))),
        $.statement_block,
        $.null_statement,
        $.if_statement,
        $.while_statement,
        $.for_statement,
        $.foreach_statement,
        $.try_statement,
      ),
  },
});
