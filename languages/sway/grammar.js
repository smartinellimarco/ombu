// https://github.com/FuelLabs/sway/tree/master/sway-ast/src

// Between a product and a unary: `-a ** b * c`
const POWER = 11;

const list = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar(upstream, {
  name: "sway",

  rules: {
    // type A; in a trait
    type_item: ($, original) => choice(original, seq("type", field("name", $._type_identifier), ";")),

    // a in 0x1: u64 = 2, and names { a: u64 = 2 }
    storage_item: $ => seq("storage", field("body", alias($._storage_list, $.storage_content_list))),
    _storage_list: $ =>
      seq("{", list(choice(alias($._storage_field, $.storage_content), $.storage_namespace)), "}"),
    _storage_field: $ =>
      seq(
        repeat($.attribute_item),
        alias($._keyed_field, $.field_declaration),
        "=",
        field("value", $._expression),
      ),
    _keyed_field: $ =>
      seq(
        field("name", $._field_identifier),
        optional(seq("in", field("key", $._expression))),
        ":",
        field("type", $._type),
      ),
    storage_namespace: $ =>
      seq(
        repeat($.attribute_item),
        field("name", $.identifier),
        field("body", alias($._storage_list, $.storage_content_list)),
      ),
    // storage::names.a
    storage: $ => seq("storage", repeat(seq("::", field("namespace", $.identifier))), ".", $.identifier),

    // str[N], __slice[T] and __ptr[T]
    primitive_type: ($, original) =>
      choice(...original.members.slice(0, -1), prec.right(seq("str", optional(seq("[", $._expression, "]"))))),
    _type: ($, original) => choice(original, $.slice_type),
    slice_type: $ => seq(choice("__slice", "__ptr"), "[", field("element", $._type), "]"),

    // panic "why";
    _expression_except_range: ($, original) => choice(original, $.panic_expression),
    panic_expression: $ => choice(prec.left(seq("panic", $._expression)), prec(-1, "panic")),

    // a ** b
    binary_expression: ($, original) =>
      choice(
        original,
        prec.left(
          POWER,
          seq(field("left", $._expression), field("operator", "**"), field("right", $._expression)),
        ),
      ),

    // asm(ptr: (a.ptr(), a.len())) { … }
    asm_parameter: $ => seq(field("pattern", $._pattern), optional(seq(":", field("value", $._expression)))),
  },
});
