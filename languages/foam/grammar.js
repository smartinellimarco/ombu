// The dictionaries of OpenFOAM, by the tokens its own reader has: a word can have brackets, `div(phi,U)`,
// and what goes on up to a `;` is a row of values.
// https://doc.cfd.direct/openfoam/user-guide/basic-file-format
const WORD = `[^\\s"';{}()\\[\\]$#/]`;

const nested = depth => (depth === 0 ? "" : `|\\((${WORD}${nested(depth - 1)})*\\)`);

const word = first => new RegExp(`${first}(${WORD}${nested(6)})*`);

module.exports = grammar({
  name: "foam",

  extras: $ => [/\s/, $.comment],

  conflicts: $ => [[$._pair, $._argument]],

  rules: {
    source_file: $ => repeat($._statement),

    _statement: $ =>
      choice(
        $.dictionary,
        $.entry,
        $._directive,
        $.conditional,
        $._data,
        $.variable,
        ";",
      ),

    // `solvers { ... }`
    dictionary: $ => prec.right(seq(field("name", $._key), field("body", $.block))),

    // `endTime 500;`
    entry: $ => seq(field("name", $._name), repeat(field("value", $._value)), ";"),

    _name: $ => prec(1, choice($.word, $.string)),

    _key: $ => prec(1, choice($._name, $.variable)),

    block: $ => seq("{", repeat($._statement), "}"),

    // The files of a mesh are a list with its size before it.
    _data: $ => prec.right(choice(seq($.number, optional(choice($.list, $.uniform_list))), $.list)),

    // Values

    _value: $ =>
      choice(
        $.word,
        $.string,
        $.number,
        $.variable,
        $.list,
        $.uniform_list,
        $.dimensions,
        $.code,
        $._directive,
        $.block,
        $.operator,
      ),

    // `(0 1 2)`, and of dictionaries, `(inlet { ... } outlet { ... })`
    list: $ => seq("(", repeat(choice($._value, alias($._item, $.dictionary), ";")), ")"),

    _item: $ => prec(1, seq(field("name", $._key), field("body", $.block))),

    // `100{0}`, the same item a number of times
    uniform_list: $ => prec(1, seq(token.immediate("{"), $._value, "}")),

    // `[0 2 -1 0 0 0 0]` and `[m^2/s]`
    dimensions: $ => seq("[", repeat(choice($.number, $.unit)), "]"),

    unit: _ => /[^\s\[\];\d+-][^\s\[\];]*/,

    // Directives, as `#include "a"` and `#calc "$a * 2"`

    _directive: $ => choice($.directive, $.call_directive, $.lone_directive),

    directive: $ =>
      prec.right(seq(field("name", $.directive_name), field("argument", $._argument))),

    _argument: $ =>
      choice($.word, $.string, $.number, $.variable, $.list, $.code, $.block, $._directive),

    lone_directive: $ =>
      field("name", alias(token(prec(1, /#(codeBlock|endCodeBlock|print)/)), $.directive_name)),

    directive_name: _ => /#[A-Za-z_]\w*\??/,

    // `#includeFunc patchAverage(patch = outlet, fields = (p U))`
    call_directive: $ =>
      prec.right(
        seq(
          field("name", alias(token(prec(1, /#include(Func|Model|Constraint)/)), $.directive_name)),
          field("function", alias($._function_name, $.word)),
          optional(field("arguments", $.arguments)),
        ),
      ),

    _function_name: _ => token(prec(1, /[A-Za-z_][\w:.\-]*/)),

    arguments: $ => seq("(", repeat(choice(alias($._argument_name, $.word), $.named_argument, $._value)), ")"),

    named_argument: $ =>
      seq(field("name", alias($._argument_name, $.word)), "=", field("value", choice(alias($._argument_name, $.word), $._value))),

    _argument_name: _ => token(prec(1, /[A-Za-z_][\w:.\-]*/)),

    // #ifeq $a b ... #else ... #endif
    conditional: $ =>
      seq(
        choice(
          seq(alias("#ifeq", $.directive_name), choice($._pair, seq($._argument, $._argument))),
          seq(alias("#if", $.directive_name), $._argument),
        ),
        repeat($._statement),
        optional(seq(alias("#else", $.directive_name), repeat($._statement))),
        alias("#endif", $.directive_name),
      ),

    // #ifeq ($a b)
    _pair: $ => prec.dynamic(1, $.list),

    code: $ => seq("#{", optional(alias($._code, $.code_body)), "#}"),

    _code: _ => token(prec(1, /([^#]|#+[^#}])+/)),

    // `$p`, `$:a.b`, `$!inlet/U`, `${p}` and `${${FOAM_CASE}/0/U!inlet}`
    variable: _ => token(choice(/\$[\w:.!\/^][\w:.!\/^|+-]*/, /\$\{([^{}\s]|\$?\{[^{}]*\})*\}/)),

    number: _ => token(prec(1, /[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?/)),

    // `<patch>` and `...` are what a template leaves to fill in.
    word: _ => token(choice(word("[A-Za-z_]"), /<\w+>/, "...", /[+-]?\d[\w.+-]*[A-Za-z_][\w.+:-]*/)),

    operator: _ => token(prec(-1, /[^\s"';{}()\[\]$#]/)),

    string: $ =>
      seq(
        '"',
        repeat(choice($.escape_sequence, alias(token.immediate(prec(2, /\$\{[^{}\s"]*\}|\$[\w:.!\/]+/)), $.variable), token.immediate(prec(1, /[^"\\$]+|\$/)))),
        token.immediate('"'),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(.|\n)/)),

    comment: _ => token(prec(2, choice(/\/\/[^\n]*/, /\/\*([^*]|\*+[^*\/])*\*+\//))),
  },
});
