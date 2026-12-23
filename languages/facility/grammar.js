// https://facilityapi.github.io/define/fsd
const separated = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar({
  name: "facility",

  extras: $ => [/\s/, $.comment, $.doc_comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => seq($.service, optional($.remarks)),

    // The items go between braces, or in the rest of the file after a `;`
    service: $ =>
      seq(
        repeat($.attribute_list),
        "service",
        field("name", $.identifier),
        choice(field("body", $.service_body), seq(optional(";"), repeat($._item))),
      ),

    service_body: $ => seq("{", repeat($._item), "}"),

    _item: $ => choice($.method, $.data, $.enum, $.errors, $.extern),

    method: $ =>
      seq(
        repeat($.attribute_list),
        choice("method", "event"),
        field("name", $.identifier),
        field("request", $.fields),
        ":",
        field("response", $.fields),
      ),

    data: $ =>
      seq(repeat($.attribute_list), "data", field("name", $.identifier), field("body", $.fields)),

    enum: $ =>
      seq(repeat($.attribute_list), "enum", field("name", $.identifier), field("body", $.values)),

    errors: $ =>
      seq(repeat($.attribute_list), "errors", field("name", $.identifier), field("body", $.values)),

    extern: $ =>
      seq(repeat($.attribute_list), "extern", choice("data", "enum"), field("name", $.identifier), ";"),

    values: $ => seq("{", separated($.value), "}"),

    value: $ => seq(repeat($.attribute_list), field("name", $.identifier)),

    fields: $ => seq("{", repeat($.field), "}"),

    field: $ =>
      seq(
        repeat($.attribute_list),
        field("name", $.identifier),
        ":",
        field("type", $._type),
        optional("!"),
        ";",
      ),

    _type: $ => choice($.primitive_type, $.type_identifier, $.generic_type, $.array_type),

    primitive_type: _ =>
      choice(
        "boolean", "bytes", "datetime", "decimal", "double", "error", "float", "int32", "int64", "object", "string",
      ),

    type_identifier: $ => $.identifier,

    generic_type: $ => seq(field("name", choice("map", "nullable", "result")), "<", $._type, ">"),

    array_type: $ => seq($._type, "[", "]"),

    // [obsolete, http(method: GET, path: "/widgets")]
    attribute_list: $ => seq("[", separated($.attribute), "]"),

    attribute: $ => seq(field("name", $.identifier), optional(field("arguments", $.arguments))),

    arguments: $ => seq("(", separated($.argument), ")"),

    argument: $ => seq(field("name", $.identifier), ":", field("value", choice($.string, $.number, $.word))),

    string: $ => seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate(/\\(["\\\/bfnrt]|u[0-9a-fA-F]{4})/),

    number: _ => token(prec(1, /[+-]?\d+(\.\d+)?/)),

    word: _ => /[0-9A-Za-z.+_-]+/,

    identifier: _ => /[A-Za-z_][0-9A-Za-z_]*/,

    doc_comment: _ => token(prec(1, /\/\/\/[^\n]*/)),

    comment: _ => /\/\/[^\n]*/,

    // The rest of the file, in Markdown
    remarks: _ => /#(.|\r?\n)*/,
  },
});
