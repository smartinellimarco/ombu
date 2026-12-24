// https://smithy.io/2.0/spec/idl.html
// Any of them can be `for` a resource
const container = (word, $) =>
  seq(word, $.identifier, optional($.structure_resource), optional($.mixins), $.shape_members);

module.exports = grammar(upstream, {
  name: "smithy",

  rules: {
    list_statement: $ => container("list", $),

    map_statement: $ => container("map", $),

    set_statement: $ => container("set", $),

    union_statement: $ => container("union", $),

    shape_member: $ =>
      seq(
        repeat($.trait_statement),
        optional($.member_index),
        choice(seq(alias($.identifier, $.field), ":", $._target), $.shape_member_elided),
        optional($.value_assignment),
      ),

    // 1. name: String
    member_index: _ => seq(/\d+/, token.immediate(".")),

    _target: $ => choice($.shape_id, $.inline_list, $.inline_map),

    // names: [String]
    inline_list: $ => seq("[", repeat($.trait_statement), $._target, "]"),

    // tags: {String: [Integer]}
    inline_map: $ =>
      seq("{", repeat($.trait_statement), $._target, ":", repeat($.trait_statement), $._target, "}"),

    literal: ($, original) => choice(original, $.tagged_literal),

    // #re "\d+"
    tagged_literal: $ => seq(field("tag", $.literal_tag), alias($._raw_string, $.string)),

    literal_tag: _ => /#[A-Za-z_]\w*/,

    _raw_string: _ => choice(/"([^"\\]|\\[^\n])*"/, /"""("{0,2}([^"\\]|\\[^\n]))*"""/),
  },
});
