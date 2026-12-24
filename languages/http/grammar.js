// inherits: _last_line
module.exports = grammar(upstream, {
  name: "http",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    _blank_line: ($, original) => original,

    // `{{$dotenv NAME}}` and `{{$randomInt 1 5}}`
    variable: $ =>
      seq(
        token(prec(1, "{{")),
        optional(/\p{Zs}+/),
        field("name", $.identifier),
        repeat(seq(/\p{Zs}+/, field("argument", alias(/[^\s{}]+/, $.argument)))),
        optional(/\p{Zs}+/),
        token(prec(1, "}}")),
      ),
  },
});
