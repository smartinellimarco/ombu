// https://www.doxygen.nl/manual/config.html
// https://github.com/doxygen/doxygen/blob/master/src/configimpl.l

// The options with a list of `name=value`
const MAPS = [
  "ALIASES",
  "EXTENSION_MAPPING",
  "EXTRA_SEARCH_MAPPINGS",
  "FILTER_PATTERNS",
  "FILTER_SOURCE_PATTERNS",
  "PREDEFINED",
  "TAGFILES",
  "TCL_SUBST",
];

// $(HOME) and $(PROGRAMFILES(X86)) of the environment, $file and $name of doxygen, and what CMake and
// autoconf put in: ${VERSION} and @VERSION@
const REFERENCES = [
  /\$\([A-Za-z_][\w.-]*(\([A-Za-z_][\w.-]*\))?\)/,
  /\$\{[A-Za-z_][\w.-]*\}/,
  /\$[A-Za-z_]\w*/,
  /@[A-Za-z_][\w.-]*@/,
];

// A comma parts two values, but the ones of `A(x,y)`
const WORD = /([^\s"\\,#$@(]|\\[^\s"]|\([^\s"#()]*\)|\()+/;

// Up to what can be the end of the name in `a{1}=b`, `A(x)=b` and `a:=b`
const NAME = /([^\s"\\,#$@(){}:=]|\\[^\s"])+/;

// The ones of the text itself, that start nothing
const LONE = /[$@\\:(){}]/;

const within = ($, text) =>
  choice(
    token.immediate(text),
    token.immediate(prec(-1, LONE)),
    alias($._reference, $.reference),
  );

module.exports = grammar({
  name: "doxyfile",

  // A line goes on in the next one after a `\`
  extras: $ => [/[ \t\r]/, $.line_continuation],

  inline: $ => [$._element],

  rules: {
    document: $ => seq(optional($._line), repeat(seq("\n", optional($._line)))),

    line_continuation: _ => /\\[ \t\r]*\n/,

    _line: $ => choice($.comment, $.option, $.reference),

    comment: _ => /#[^\n]*/,
    _last_comment: _ => /#([^\\\n]|\\[^ \t\r\n]|\\[ \t\r]*\n?)*/,

    option: $ =>
      seq(
        choice(
          seq(field("name", $.name), $._operator, optional(field("value", $.value))),
          seq(
            field("name", alias(choice(...MAPS), $.name)),
            $._operator,
            optional(field("value", alias($.map, $.value))),
          ),
        ),
        optional(alias($._last_comment, $.comment)),
      ),
    name: _ => /@?[A-Za-z_]\w*/,
    _operator: _ => choice("=", "+="),

    value: $ => repeat1(choice($._element, ",")),
    _element: $ => choice($.boolean, $.number, $.string, $.word),
    boolean: _ => choice("NO", "YES", "no", "yes"),
    number: _ => /[+-]?\d+/,

    // src/$(NAME)/a.h
    word: $ => seq(choice(WORD, token(prec(-1, LONE)), $.reference), repeat(within($, WORD))),
    reference: _ => token(choice(...REFERENCES)),
    _reference: _ => token.immediate(choice(...REFERENCES)),

    string: $ => seq('"', repeat($._text), token.immediate('"')),
    _text: $ =>
      choice(
        alias(token.immediate(prec(1, '\\"')), $.escape),
        alias(token.immediate(/([^"\\$@\n]|\\[^"\s])+/), $.string_content),
        alias(token.immediate(prec(-1, LONE)), $.string_content),
        alias($._reference, $.reference),
      ),

    // a{1}="b c", "a{1}=b c" and "a"
    map: $ => repeat1(choice($.pair, alias($.quoted_pair, $.string), ",")),
    pair: $ =>
      seq(
        field("name", alias($._first_name, $.pair_name)),
        optional($.parameters),
        optional(seq($._pair_operator, optional(field("value", alias($._pair_word, $.pair_value))))),
      ),
    _first_name: $ => seq(choice(NAME, token(prec(-1, LONE)), $.reference), repeat(within($, NAME))),
    _pair_word: $ =>
      choice(repeat1(within($, WORD)), seq(token.immediate('"'), repeat($._text), token.immediate('"'))),

    quoted_pair: $ =>
      seq(
        '"',
        alias($._quoted_pair, $.pair),
        token.immediate('"'),
      ),
    _quoted_pair: $ =>
      seq(
        field("name", alias($._quoted_name, $.pair_name)),
        optional($.parameters),
        optional(seq($._pair_operator, optional(field("value", alias($._quoted_value, $.pair_value))))),
      ),
    _quoted_name: $ => repeat1(within($, /([^"\\$@(){}:=\n]|\\[^"\s])+/)),
    _quoted_value: $ => repeat1($._text),

    parameters: _ => token.immediate(/\([^()\n"]*\)|\{[^{}\n"]*\}/),
    _pair_operator: _ => choice(token.immediate("="), token.immediate(":=")),
  },
});
