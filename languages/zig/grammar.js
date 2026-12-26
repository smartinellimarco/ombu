// https://github.com/ziglang/zig/blob/master/doc/langref/grammar.peg

// A container with one word more before it
const container = original => {
  const [layout, ...rest] = original.members;

  return seq(optional(choice("bitpack", ...layout.members[0].members)), ...rest);
};

// They were words of the language, and they are names since their expressions left it
const NO_LONGER = ["async", "await", "usingnamespace"];

const name = $ => choice($.identifier, alias(choice($.builtin_type, ...NO_LONGER), $.identifier));

const type = $ =>
  choice(
    $.primary_type_expression,
    $.if_type_expression,
    $.comptime_type_expression,
    $.error_set_declaration,
    $.parenthesized_expression,
  );

const comma = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar(upstream, {
  name: "zig",

  rules: {
    struct_declaration: ($, original) => container(original),
    opaque_declaration: ($, original) => container(original),
    enum_declaration: ($, original) => container(original),
    union_declaration: ($, original) => container(original),

    container_field: $ =>
      prec.right(
        prec.dynamic(
          1,
          seq(
            optional("comptime"),
            choice(
              seq(field("name", choice(name($), $._reserved_identifier)), ":", field("type", type($))),
              field("name", choice(type($), alias(choice(...NO_LONGER), $.identifier))),
            ),
            optional($.byte_alignment),
            optional(seq("=", $.expression)),
          ),
        ),
      ),

    // : [_] "={rdx}" (-> [*]const T) : … : .{ .memory = true }
    asm_output_item: $ =>
      seq(
        $._asm_name,
        choice($.string, $.multiline_string),
        "(",
        choice(seq("->", choice($.type_expression, $.if_type_expression, $.comptime_type_expression)), $.identifier),
        ")",
      ),
    asm_input_item: $ =>
      seq($._asm_name, choice($.string, $.multiline_string), "(", $.expression, ")"),
    _asm_name: $ => seq("[", choice($.identifier, $._reserved_identifier), "]"),
    asm_clobbers: $ => seq(":", comma($.expression)),
  },
});
