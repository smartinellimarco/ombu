// MLIR is open: every dialect writes its operations as it wants. What all of them share is read here:
// the tokens, the brackets, the regions, and that an operation starts a line.
// https://mlir.llvm.org/docs/LangRef/
const lined = ($, rule) => seq(rule, repeat(seq($._separator, rule)));

const sep1 = (rule, by) => seq(rule, repeat(seq(by, rule)));

module.exports = grammar({
  name: "mlir",

  externals: $ => [$._separator, $._region_start, $._recovery],

  extras: $ => [/\s/, $.comment],

  rules: {
    source_file: $ => optional(lined($, choice($.operation, $.alias_definition, $.block, $.metadata))),

    // `#map = affine_map<(d0) -> (d0)>` and `!item = i32`
    alias_definition: $ =>
      seq(field("name", choice($.attribute_name, $.type_name)), "=", field("value", repeat1($._item))),

    // `%sum = arith.addi %a, %b : i32`
    operation: $ =>
      prec.right(seq(optional(seq($.results, "=")), field("name", choice($.operation_name, $.string)), repeat(choice($._item, alias(">", $.operator))))),

    // `%a:2, %b`
    results: $ => sep1(seq($.value, optional(seq(":", $.number))), ","),

    operation_name: $ => $._word,

    // An empty one is the same as an empty dictionary.
    region: $ => seq("{", $._region_start, lined($, choice($.operation, $.alias_definition, $.block)), "}"),

    // `^bb0(%a: i32):`
    block: $ =>
      prec.right(
        seq(field("label", $.block_name), optional(field("arguments", $.group)), ":", optional(lined($, $.operation))),
      ),

    // Attributes

    dictionary: $ => seq("{", repeat(choice($.attribute_entry, $._item)), "}"),

    attribute_entry: $ =>
      prec.right(
        1,
        seq(field("name", choice(alias($._word, $.identifier), $.string)), "=", field("value", repeat1($._value))),
      ),

    // {-# dialect_resources: { ... } #-}
    metadata: $ => seq("{-#", repeat($._item), "#-}"),

    // What an operation is made of

    _item: $ => choice($._value, ","),

    _value: $ =>
      choice(
        alias($._word, $.identifier),
        seq($.value, optional($.result_number)),
        $.symbol,
        $.block_name,
        $.attribute,
        $.type,
        $.parameterized,
        $.dimensions,
        $.number,
        $.string,
        $.group,
        $.list,
        $.angle_group,
        $.dictionary,
        $.region,
        $.operator,
        ":",
        "=",
        "->",
      ),

    group: $ => seq("(", repeat($._item), ")"),

    list: $ => seq("[", repeat($._item), "]"),

    angle_group: $ => seq("<", repeat($._item), ">"),

    // `tensor<4x?xf32>` and `dense<[1, 2]>`
    parameterized: $ => prec(1, seq(field("name", alias($._word, $.identifier)), field("arguments", $.angle_group))),

    // `#map`, `#arith.overflow<nsw>`
    attribute: $ => prec.right(seq($.attribute_name, optional($.angle_group))),

    // `!item`, `!llvm.ptr<3>`
    type: $ => prec.right(seq($.type_name, optional($.angle_group))),

    // Tokens

    // `4x?x[8]x`
    dimensions: _ => /((\d+|\?|\*|\[\d+\])x)+/,

    number: _ => /0x[0-9A-Fa-f]+|\d+(\.\d*)?([eE][+-]?\d+)?/,

    value: _ => /%([\w$.]|-[\w$.])+/,

    // `%pair#1`
    result_number: _ => token.immediate(/#\d+/),

    // `@name` and `@module::@name`
    symbol: $ => prec.right(sep1($.symbol_name, "::")),

    symbol_name: $ => choice(/@[\w$.\-]+/, seq("@", $.string)),

    block_name: _ => /\^[\w$.\-]+/,

    attribute_name: _ => /#[\w$.]+/,

    type_name: _ => /![\w$.]+/,

    operator: _ => choice("*", "+", "-", "/", "?", "|", "||", "&", "&&", "==", "!=", "<=", ">=", /<- /, "::", "..", "...", "!", "$", "x", "#", ".", ";", "~", "^"),

    string: $ =>
      seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate(prec(1, /\\([0-9A-Fa-f]{2}|[^\n])/)),

    _word: _ => /[A-Za-z_][\w$]*(\.[\w$]+)*/,

    comment: _ => /\/\/[^\n]*/,
  },
});
