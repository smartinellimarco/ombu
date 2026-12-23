// https://developers.weixin.qq.com/miniprogram/dev/reference/wxml/
// Tags as those of XML, with `{{ }}` in the text and the values.
const quoted = ($, quote, text) =>
  seq(
    quote,
    repeat(choice(alias(token.immediate(prec(1, text)), $.attribute_value), $.entity, $.interpolation)),
    token.immediate(quote),
  );

module.exports = grammar({
  name: "wxml",

  extras: _ => [/\s/],

  rules: {
    document: $ => repeat($._node),

    _node: $ => choice($.comment, $.element, $.script_element, $.text, $.entity, $.interpolation),

    comment: _ => token(prec(1, /<!--([^-]|-[^-]|--+[^->])*--+>/)),

    element: $ => choice(seq($.start_tag, repeat($._node), $.end_tag), $.self_closing_tag),

    start_tag: $ => seq("<", $.tag_name, repeat($.attribute), ">"),

    end_tag: $ => seq("</", $.tag_name, ">"),

    self_closing_tag: $ => seq("<", $.tag_name, repeat($.attribute), "/>"),

    // <wxs module="m"> with its code
    script_element: $ =>
      choice(
        seq(alias($._script_start_tag, $.start_tag), optional($.raw_text), alias($._script_end_tag, $.end_tag)),
        alias($._script_self_closing_tag, $.self_closing_tag),
      ),

    _script_start_tag: $ => seq("<", alias("wxs", $.tag_name), repeat($.attribute), ">"),

    _script_end_tag: $ => seq("</", alias("wxs", $.tag_name), ">"),

    _script_self_closing_tag: $ => seq("<", alias("wxs", $.tag_name), repeat($.attribute), "/>"),

    raw_text: _ => token(prec(-1, /([^<\s]|<[^\/])([^<]|<[^\/])*/)),

    tag_name: _ => /[A-Za-z_][\w:.-]*/,

    attribute: $ =>
      seq($.attribute_name, optional(seq("=", choice($.quoted_attribute_value, $.attribute_value, $.interpolation)))),

    attribute_name: _ => /[^\s<>"'=\/{}]+/,

    attribute_value: _ => /[^\s<>"'={}]+/,

    quoted_attribute_value: $ => choice(quoted($, '"', /[^"{&]+|[{&]/), quoted($, "'", /[^'{&]+|[{&]/)),

    entity: _ => token(prec(2, /&([A-Za-z]+|#\d+|#[xX][0-9A-Fa-f]+);/)),

    text: $ => prec.right(repeat1($._text)),

    _text: _ => choice(/[^<{}&\s]([^<{}&]*[^<{}&\s])?/, "{", "}", "&"),

    // {{ a ? b : c }}, or the names of an object: {{ a, b: c, ...d }}
    interpolation: $ => seq(token(prec(3, "{{")), optional(seq($._item, repeat(seq(",", $._item)), optional(","))), "}}"),

    _item: $ => choice($.expression, $.pair, $.spread),

    pair: $ => prec(1, seq(alias(choice($._name, $._string), $.property_name), ":", $.expression)),

    spread: $ => seq("...", $.expression),

    expression: $ => prec.right(repeat1(choice($._name, $._string, $._signs, $._brackets, ":"))),

    _name: _ => /[\p{L}_$][\p{L}\p{N}_$]*/,

    _string: _ => /"[^"]*"|'[^']*'|`[^`]*`/,

    _signs: _ => /[^\p{L}_$\s"'`,:(){}\[\]]+/,

    _brackets: $ =>
      choice(
        seq("(", repeat(choice($.expression, ",")), ")"),
        seq("[", repeat(choice($.expression, ",")), "]"),
        seq("{", repeat(choice($.expression, ",")), "}"),
      ),
  },
});
