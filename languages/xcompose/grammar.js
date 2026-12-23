module.exports = grammar(upstream, {
  name: "xcompose",

  rules: {
    include: $ =>
      seq("include", $._space, '"', repeat(choice("%L", "%H", "%S", alias($._path, $.text))), '"', optional($._space)),

    _path: _ => /[^"%\n]+/,

    sequence: $ =>
      seq(
        repeat1(seq($.event, optional($._space))),
        ":",
        optional($._space),
        $.result,
        optional($._space),
        optional($.comment),
      ),

    string: $ => seq('"', repeat(choice($.escape_sequence, $.octal, $.hex, $.text)), '"'),

    escape_sequence: _ => /\\[^0-7xX\n]/,

    text: _ => /[^"\\\n]+/,
  },
});
