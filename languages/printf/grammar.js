// The formats of C, and the ones of its family: of Java, PHP, Python, awk and the shell.
module.exports = grammar(upstream, {
  name: "printf",

  rules: {
    // A `%` with no format is just that, and the type of the `%10` of `"%10" PRIu64` is in another string
    format_string: $ =>
      seq(repeat(choice($._text, $.format, "%%")), optional(choice("%", alias($._before_type, $.format)))),

    _before_type: $ => seq("%", $._options),
    _options: $ => choice(seq($.argument, optional($._after_argument)), $._after_argument),
    _after_argument: $ => choice(seq($.flags, optional($._size)), $._size),
    _size: $ => choice(seq($.width, optional($.precision)), $.precision),

    format: $ =>
      seq(
        "%",
        optional($._options),
        // The `q` of `%qd` is a size, and the one of `%q` what it writes
        choice($.type, seq($.size, alias(token.immediate(prec(1, /[a-zA-Z]/)), $.type)), alias($.size, $.type)),
      ),

    // `%1$s` of POSIX, `%<s` of Java, `%(name)s` of Python and `%(%F)T` of bash
    argument: _ => token(choice(/[1-9][0-9]*\$/, "<", /\([A-Za-z_][\w.]*\)/, /\(%[^)]*\)/)),

    flags: _ => /[-#0 +',(]+/,

    // `*2$` is the second argument, and `*10` of PHP fills with a star
    width: _ => /[1-9][0-9]*|\*([0-9]+\$?)?/,

    precision: _ => /\.([0-9]*|\*([0-9]+\$)?)/,

    size: _ => token(prec(2, choice("hh", "h", "l", "ll", "L", "j", "z", "t", "q", "I", "I32", "I64", /wf?[0-9]*/))),

    type: $ => choice(/[a-zA-Z]/, $.set),

    // `%[^,]` of scanf
    set: _ => /\[\^?\]?[^\]]*\]/,

    _text: _ => choice(/[^%]+/, /%[^%\w\-#+',(.<*\[ ]/),
  },
});
