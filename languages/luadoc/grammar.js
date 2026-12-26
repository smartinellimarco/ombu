// The annotations of LuaCATS, a line each: https://luals.github.io/wiki/annotations/
//
// Nothing separates a type from the text about it, so the text is what can't go on as a type.
const list = rule => seq(rule, repeat(seq(",", rule)));

const tag = ($, name) => alias("@" + name, $.tag_name);

module.exports = grammar({
  name: "luadoc",

  conflicts: $ => [[$.table_field], [$.table_type], [$.returns], [$.identifier, $.type_name]],

  extras: _ => [/[ \t\r]/],

  rules: {
    documentation: $ => seq(optional($._line), repeat(seq("\n", optional($._line)))),

    _line: $ => seq($._annotation, optional(prec.dynamic(-9, $.comment))),

    _annotation: $ =>
      choice(
        $.alias_annotation,
        $.as_annotation,
        $.cast_annotation,
        $.class_annotation,
        $.diagnostic_annotation,
        $.enum_annotation,
        $.field_annotation,
        $.generic_annotation,
        $.language_annotation,
        $.module_annotation,
        $.operator_annotation,
        $.overload_annotation,
        $.param_annotation,
        $.return_annotation,
        $.see_annotation,
        $.source_annotation,
        $.type_annotation,
        $.vararg_annotation,
        $.version_annotation,
        $.annotation,
        $.continuation,
      ),

    alias_annotation: $ =>
      seq(
        tag($, "alias"),
        field("name", $.type_name),
        optional($.type_parameters),
        optional(field("type", $._type)),
      ),

    as_annotation: $ => seq(tag($, "as"), field("type", $._type)),

    cast_annotation: $ =>
      seq(
        tag($, "cast"),
        field("name", $.identifier),
        list(choice(seq(choice("+", "-"), choice($._type, "?")), $._type, "?")),
      ),

    class_annotation: $ =>
      seq(
        tag($, "class"),
        optional($.attributes),
        field("name", $.type_name),
        optional($.type_parameters),
        optional(seq(":", list(field("parent", $._type)))),
      ),

    diagnostic_annotation: $ =>
      seq(tag($, "diagnostic"), field("mode", $.diagnostic_mode), optional(seq(":", list($.diagnostic)))),

    enum_annotation: $ => seq(tag($, "enum"), optional($.attributes), field("name", $.type_name)),

    field_annotation: $ =>
      seq(
        tag($, "field"),
        optional($.attributes),
        optional($.visibility),
        field("name", choice($.identifier, $.index)),
        optional("?"),
        optional(field("type", $._type)),
      ),

    generic_annotation: $ => seq(tag($, "generic"), list($.type_parameter)),

    language_annotation: $ => seq(tag($, "language"), field("name", $.identifier)),

    module_annotation: $ => seq(tag($, "module"), field("name", $.string)),

    operator_annotation: $ =>
      seq(
        tag($, "operator"),
        field("name", $.identifier),
        optional(seq("(", optional(field("operand", $._type)), ")")),
        optional(seq(":", field("type", $._type))),
      ),

    overload_annotation: $ => seq(tag($, "overload"), field("type", $._type)),

    param_annotation: $ =>
      seq(
        tag($, "param"),
        optional($.attributes),
        field("name", choice($.identifier, "...")),
        optional("?"),
        optional(field("type", $._type)),
      ),

    return_annotation: $ => seq(tag($, "return"), optional(list($.return))),

    return: $ =>
      choice(
        prec.right(seq(field("type", $._type), optional(field("name", $.identifier)))),
        prec.right(seq("...", optional(field("type", $._type)))),
      ),

    see_annotation: $ => seq(tag($, "see"), optional(choice($.reference, $.url))),

    source_annotation: $ => seq(tag($, "source"), $.path),

    type_annotation: $ => seq(tag($, "type"), optional(list(field("type", $._type)))),

    vararg_annotation: $ => seq(tag($, "vararg"), field("type", $._type)),

    version_annotation: $ => seq(tag($, "version"), list($.version)),

    // `@async`, `@deprecated`, `@meta name`, and the ones of other tools
    annotation: $ => $.tag_name,

    tag_name: _ => /@[A-Za-z][\w.-]*/,

    // The values of an `@alias`, a line each. The `>` is the one by default.
    continuation: $ => seq(choice("|", "|>", "|+"), field("type", $._type)),

    // Types

    _type: $ =>
      choice(
        $.array_type,
        $.function_type,
        $.generic_type,
        $.index_type,
        $.intersection_type,
        $.keyof_type,
        $.literal_type,
        $.optional_type,
        $.parenthesized_type,
        $.table_type,
        $.template_type,
        $.tuple_type,
        $.type_name,
        $.union_type,
        $.variadic_type,
      ),

    union_type: $ => prec.left(1, seq(optional($._type), "|", $._type)),

    intersection_type: $ => prec.left(2, seq($._type, "&", $._type)),

    keyof_type: $ => prec.right(3, seq("keyof", $._type)),

    optional_type: $ => prec(3, seq($._type, "?")),

    variadic_type: $ => prec(3, seq($._type, "...")),

    array_type: $ => prec(3, seq($._type, token.immediate("["), "]")),

    index_type: $ => prec(3, seq($._type, token.immediate("["), $._type, "]")),

    generic_type: $ => prec(3, seq($.type_name, "<", list($._type), ">")),

    parenthesized_type: $ => seq("(", list(choice($._result, $._named_result)), ")"),

    tuple_type: $ => seq("[", optional(list($._result)), "]"),

    // What it has can go on in the comments below, and each one is read alone
    table_type: $ =>
      seq("{", repeat(seq($.table_field, choice(",", ";"))), optional($.table_field), optional("}")),

    // `fun(): string, b: number`: when there is a list around the function, what has a name after a comma
    // is of the list.
    table_field: $ =>
      prec.dynamic(
        1,
        seq(
          field("name", choice($.identifier, $.index)),
          optional("?"),
          optional(seq(":", field("type", $._type))),
        ),
      ),

    // `[string]`, and `[K in keyof T]`
    index: $ => seq("[", optional(seq(field("name", $.type_name), "in")), $._type, "]"),

    function_type: $ =>
      prec.right(
        seq(
          optional(seq("async", optional(seq(token.immediate("["), list($.identifier), "]")))),
          "fun",
          optional($.type_parameters),
          optional($.parameters),
          optional(seq(":", $.returns)),
        ),
      ),

    parameters: $ => seq("(", optional(list($.parameter)), ")"),

    parameter: $ =>
      prec.dynamic(
        1,
        seq(
          optional($.attributes),
          choice(
            seq(field("name", $.identifier), optional("?"), optional(seq(":", field("type", $._type)))),
            seq("...", optional(seq(optional(":"), field("type", $._type)))),
          ),
        ),
      ),

    returns: $ => list(choice($._result, $._named_result)),

    _result: $ => choice($._type, prec.right(seq("...", optional($._type)))),

    _named_result: $ => seq(field("name", choice($.identifier, "...")), optional("?"), ":", $._type),

    type_parameters: $ => seq("<", list($.type_parameter), ">"),

    type_parameter: $ =>
      seq(
        optional("..."),
        field("name", $.type_name),
        optional("..."),
        optional(seq(":", field("parent", $._type))),
        optional(seq("=", field("default", $._type))),
      ),

    // The name of a class that is what an argument says: `T`
    template_type: $ => seq("`", $.type_name, "`"),

    literal_type: $ => choice($.string, $.number, $.boolean),

    // Words

    attributes: $ => seq("(", list($.identifier), ")"),

    visibility: _ => choice("package", "private", "protected", "public"),

    diagnostic_mode: _ => choice("disable", "disable-line", "disable-next-line", "enable"),

    diagnostic: _ => /[A-Za-z*][\w*-]*/,

    reference: _ => /[^\s@#]+/,

    url: _ => token(prec(1, /https?:\/\/\S+/)),

    path: _ => /\S+/,

    version: _ => /[<>]?=? *([0-9]+\.[0-9]+|JIT)/,

    identifier: $ => choice($._name, "async"),

    type_name: $ => $._name,

    _name: $ =>
      prec.right(
        choice(
          seq(
            /[\p{L}_][\p{L}\p{N}_]*/,
            repeat(token.immediate(/[.-][\p{L}\p{N}_]+/)),
            optional(token.immediate(/\.?\*/)),
          ),
          seq("async", repeat1(token.immediate(/[.-][\p{L}\p{N}_]+/))),
        ),
      ),

    string: _ => /"([^"\\\r\n]|\\.)*"|'([^'\\\r\n]|\\.)*'/,

    number: _ => /-?(0x[0-9a-fA-F]+|[0-9]+(\.[0-9]+)?)/,

    boolean: _ => choice("false", "true"),

    comment: _ => token(prec(-1, /\S[^\r\n]*/)),
  },
});
