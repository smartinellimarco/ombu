// https://hjson.github.io/syntax.html
module.exports = grammar({
  name: "hjson",

  // What has no quotes ends where its line does, but for a number, a boolean and a null, which end
  // before a comma, a bracket and a comment too. The scanner tells which one it is.
  externals: $ => [$.unquoted_string, $.number, $.true, $.false, $.null, $.multiline_string],

  extras: $ => [/\s/, $.comment],

  supertypes: $ => [$._value],

  rules: {
    // A text with no quotes would be the key of an object with no brackets.
    document: $ =>
      optional(
        choice(
          $.object,
          alias($._members, $.object),
          $.array,
          $.string,
          $.multiline_string,
          $.number,
          $.true,
          $.false,
          $.null,
        ),
      ),

    _value: $ =>
      choice($.object, $.array, $.string, $.unquoted_string, $.multiline_string, $.number, $.true, $.false, $.null),

    object: $ => seq("{", optional($._members), "}"),

    _members: $ => repeat1(seq($.pair, optional(","))),

    pair: $ => seq(field("key", choice($.string, $.key)), ":", field("value", $._value)),

    key: _ => token(prec(-1, /[^\s,:\[\]{}"'][^\s,:\[\]{}]*/)),

    array: $ => seq("[", repeat(seq($._value, optional(","))), "]"),

    string: $ =>
      choice(
        seq('"', repeat(choice($.escape_sequence, alias(token.immediate(prec(1, /[^"\\\n]+/)), $.string_content))), '"'),
        seq("'", repeat(choice($.escape_sequence, alias(token.immediate(prec(1, /[^'\\\n]+/)), $.string_content))), "'"),
      ),

    escape_sequence: _ => token.immediate(/\\(["'\\\/bfnrt]|u[0-9a-fA-F]{4})/),

    comment: _ => token(choice(/#[^\n]*/, /\/\/[^\n]*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),
  },
});
