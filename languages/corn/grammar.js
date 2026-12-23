module.exports = grammar(upstream, {
  name: "corn",

  rules: {
    input: _ => /\$[A-Za-z_][A-Za-z0-9_]*/,

    path_seg: _ => token(choice(/'([^'\\\n]|\\.)+'/, /[^=.\s'{}]([^=.\s{}])*/)),

    float: _ => /-?\d+(\.\d+([eE][+-]?\d+)?|[eE][+-]?\d+)/,

    // A `//` inside of a string is text.
    string: $ =>
      seq('"', repeat(choice(alias($._input_of_string, $.input), $.escape_sequence, alias($._text, $.char))), '"'),

    _input_of_string: _ => token.immediate(prec(2, /\$[A-Za-z_][A-Za-z0-9_]*/)),

    _text: _ => token.immediate(prec(1, /[^"\\$]+|\$/)),

    escape_sequence: _ => token.immediate(prec(1, /\\(u[0-9a-fA-F]{4}|[^u])/)),
  },
});
