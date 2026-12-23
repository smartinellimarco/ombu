// https://yihui.org/knitr/patterns

// What an option has goes to the comma that isn't in a string or a bracket
let nested = /[^()\[\]"'\n]|"([^"\\\n]|\\.)*"|'([^'\\\n]|\\.)*'/;
for (let depth = 0; depth < 4; depth++) {
  nested = choice(/[^()\[\]"'\n]|"([^"\\\n]|\\.)*"|'([^'\\\n]|\\.)*'/, seq(/[(\[]/, repeat(nested), /[)\]]/));
}

const value = repeat1(
  choice(/[^,()\[\]"'>\n]|>[^>\n]|"([^"\\\n]|\\.)*"|'([^'\\\n]|\\.)*'/, seq(/[(\[]/, repeat(nested), /[)\]]/)),
);

module.exports = grammar({
  name: "rnoweb",

  extras: _ => [/[ \t]/],

  externals: $ => [$.latex, $.code, $._chunk_start, $._chunk_end],

  rules: {
    document: $ => repeat(choice($.chunk, $.inline, $.latex)),

    // <<label, echo=FALSE>>=
    chunk: $ =>
      seq(
        alias($._chunk_start, "<<"),
        optional($.options),
        ">>=",
        optional(/[^\r\n]+/),
        /\r?\n/,
        optional($.code),
        optional(alias($._chunk_end, "@")),
      ),

    options: $ =>
      seq(
        choice($.option, alias($._word, $.label)),
        repeat(seq(",", optional($.option))),
      ),

    option: $ =>
      choice(
        seq(field("name", alias($._word, $.option_name)), "=", field("value", $.value)),
        seq(field("name", alias("engine", $.option_name)), "=", field("value", choice($.engine, $.value))),
      ),

    // 'python'
    engine: $ => choice(seq('"', $.engine_name, '"'), seq("'", $.engine_name, "'")),

    engine_name: _ => /[A-Za-z][A-Za-z0-9_+-]*/,

    value: _ => token(prec(-1, value)),

    _word: _ => /[^\s,=>]+([ \t]+[^\s,=>]+)*/,

    inline: $ => seq("\\Sexpr", token.immediate("{"), optional(alias(/[^}]+/, $.code)), "}"),
  },
});
