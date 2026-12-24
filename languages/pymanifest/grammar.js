module.exports = grammar(upstream, {
  name: "pymanifest",

  conflicts: $ => [[$.char_range, $._char]],

  rules: {
    // The `-` that ends `[a-z_-]` is itself
    char_sequence: $ => seq("[", optional("!"), repeat1($._char), "]"),
    _char: $ => choice($.char_range, $._seq_char, "-"),
    char_range: $ => seq($._seq_char, "-", $._seq_char),
  },
});
