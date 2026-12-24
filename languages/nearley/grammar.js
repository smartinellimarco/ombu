// https://nearley.js.org/docs/grammar and its own grammar, lib/nearley-language-bootstrapped.ne
const list1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

module.exports = grammar({
  name: "nearley",

  externals: $ => [$._end_of_rule, $._recovery],

  extras: $ => [/\s/, $.comment],

  rules: {
    grammar: $ => repeat(choice($.code_block, $.directive, $.rule)),

    comment: _ => /#[^\n]*/,

    // @{% const a = 1 %}
    code_block: $ => seq("@", "{%", optional($.code), "%}"),

    code: _ => /([^%\s]|%[^}])([^%]|%[^}])*/,

    // @include "a.ne", @lexer a
    directive: $ => seq(field("name", $.directive_name), field("value", choice($.identifier, $.string))),

    directive_name: _ => /@[\w?+]+/,

    // a -> b, and the macros, a[B, C] -> $B
    rule: $ =>
      seq(field("name", $.identifier), optional(field("parameters", $.parameters)), choice("->", "=>", $._long_arrow), field("body", $.body), $._end_of_rule),

    _long_arrow: $ => alias(token(prec(-1, /[=-]+>/)), "->"),

    parameters: $ => seq(token.immediate(prec(1, "[")), list1($.identifier, ","), "]"),

    body: $ => list1($.alternative, "|"),

    alternative: $ => seq(repeat1($._element), optional($.postprocessor)),

    postprocessor: $ => seq("{%", optional($.code), "%}"),

    _element: $ => choice($.repetition, $._symbol),

    repetition: $ => seq($._element, field("quantifier", $.quantifier)),

    quantifier: _ => choice(":?", ":*", ":+"),

    _symbol: $ =>
      choice($.identifier, $.null, $.string, $.character_class, $.any_character, $.token, $.parameter, $.call, $.group),

    null: _ => "null",

    any_character: _ => ".",

    // A `]` right after the `[` is a character
    character_class: _ => /\[(\\.|[^\\\n])(\\.|[^\\\n\]])*\]/,

    // %number, of the lexer
    token: _ => /%[\w?+]+/,

    // $A, in a macro
    parameter: _ => /\$[\w?+]+/,

    // a[b, c d]
    call: $ => seq(field("name", $.identifier), $.arguments),

    arguments: $ => seq(token.immediate(prec(1, "[")), list1($.alternative, ","), "]"),

    group: $ => seq("(", $.body, ")"),

    string: $ =>
      choice(
        seq(
          '"',
          repeat(choice(alias(token.immediate(prec(1, /[^"\\\n]+/)), $.string_content), $.escape_sequence)),
          token.immediate('"'),
          optional(alias(token.immediate("i"), $.flag)),
        ),
        seq(
          "`",
          optional(alias(token.immediate(prec(1, /[^`]+/)), $.string_content)),
          token.immediate("`"),
          optional(alias(token.immediate("i"), $.flag)),
        ),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(u[0-9a-fA-F]{4}|.)/)),

    identifier: _ => /[\w?+]+/,
  },
});
