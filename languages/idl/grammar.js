// https://www.omg.org/spec/IDL/4.2/PDF

const list = (rule) => seq(rule, repeat(seq(",", rule)));

const blank = token.immediate(/[ \t]+/);

const annotation = ($, name, argument) =>
  seq(field("name", name), optional(seq("(", optional(list(argument)), ")")));

const key = ($, name) => seq(alias(name, $.arg_key), "=");

module.exports = grammar(upstream, {
  name: "idl",

  // A directive goes anywhere: between the members of a struct, the cases of a union.
  extras: ($, original) => original.concat([$.preproc_include, $.preproc_define, $.preproc_call]),

  externals: $ => [$._line_end, $._recovering],

  conflicts: $ => [
    [$.simple_declarator, $.array_declarator],
    [$.scoped_name, $.macro_call],
    [$.value_forward_dcl, $.value_box_def],
    [$.scoped_name, $.template_module_dcl],
  ],

  rules: {
    definition: ($, original) => choice(original.members[0], $.macro_call),

    // BUILT_IN_TOPIC_KEY long id;
    macro_call: $ => prec.dynamic(-1, seq(field("name", $.identifier), optional($.macro_arguments))),

    macro_arguments: $ => seq("(", optional(list($.const_expr)), ")"),

    struct_def: $ =>
      seq(
        "struct",
        $.identifier,
        optional(seq(":", field("parent", $.scoped_name))),
        "{",
        repeat(choice($.member, $.macro_call)),
        "}",
      ),

    union_def: $ =>
      seq(
        "union",
        $.identifier,
        "switch",
        "(",
        repeat($.annotation_appl),
        $.switch_type_spec,
        ")",
        "{",
        repeat(choice($.case, $.macro_call)),
        "}",
      ),

    // #define SQUARE(x) \
    //   ((x) * (x))
    preproc_define: $ =>
      seq(
        alias(token(prec(1, /#[ \t]*define/)), "#define"),
        blank,
        field("name", $.identifier),
        optional($.macro_parameters),
        optional(blank),
        optional($.preproc_arg),
        $._line_end,
      ),

    macro_parameters: $ => seq(token.immediate("("), optional(list($.identifier)), ")"),

    preproc_call: $ =>
      seq(
        field("directive", $.preproc_directive),
        optional(blank),
        field("argument", optional($.preproc_arg)),
        $._line_end,
      ),

    preproc_include: $ =>
      seq(
        alias(token(prec(1, /#[ \t]*include/)), $.keyword_include),
        field("path", choice($.string_literal, $.system_lib_string, $.identifier)),
        $._line_end,
      ),

    preproc_arg: _ => token.immediate(prec(-1, /[^\s\/\\]([^\/\n\\]|\/[^\/*\n]|\\[^\r\n]|\\\r?\n)*|\\\r?\n([^\/\n\\]|\/[^\/*\n]|\\[^\r\n]|\\\r?\n)*/)),

    // sequence<@try_construct(TRIM) string<3>, 2>
    sequence_type: $ =>
      seq("sequence", "<", $._element_type, optional(seq(",", $.positive_int_const)), ">"),

    map_type: $ =>
      seq("map", "<", $._element_type, ",", $._element_type, optional(seq(",", $.positive_int_const)), ">"),

    _element_type: $ => seq(repeat($.annotation_appl), $.type_spec),

    array_declarator: $ => seq($.identifier, repeat($.annotation_appl), repeat1($.fixed_array_size)),

    data_representation_mask: ($, original) => choice(original, $.integer_literal),

    // module Queue<Point> Points;
    template_module_dcl: $ =>
      seq("module", $.identifier, "<", $.formal_parameters, ">", "{", repeat($.tpl_definition), "}"),

    const_dcl: ($, original) => seq(repeat($.annotation_appl), original),

    annotation_appl_custom_body: $ =>
      prec.right(seq($.scoped_name, optional(seq("(", optional($.annotation_appl_params), ")")))),

    // @topic(name = "a", platform = DDS)
    annotation_appl_topic: $ =>
      annotation(
        $,
        alias(/topic/i, $.anno_name),
        choice(
          $.const_expr,
          $.topic_platform,
          seq(key($, /name/i), $.const_expr),
          seq(key($, /platform/i), choice($.topic_platform, $.const_expr)),
        ),
      ),

    annotation_appl_service: $ =>
      annotation(
        $,
        alias(/service/i, $.anno_name),
        choice($.service_platform, $.const_expr, seq(key($, /platform/i), choice($.service_platform, $.const_expr))),
      ),

    escape_sequence: _ =>
      token(prec(1, /\\([^xuU0-7]|[0-7]{1,3}|x[0-9a-fA-F]+|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8})/)),

    floating_pt_literal: $ =>
      seq(
        optional($.integer_sign),
        token(choice(/[0-9]+\.[0-9]*([eE][+-]?[0-9]+)?/, /\.[0-9]+([eE][+-]?[0-9]+)?/, /[0-9]+[eE][+-]?[0-9]+/)),
      ),

    fixed_pt_literal: $ => seq(optional($.integer_sign), token(/([0-9]+\.?[0-9]*|\.[0-9]+)[dD]/)),

    signed_longlong_int: _ => choice(/long\s+long/, "int64"),

    unsigned_short_int: _ => choice(/unsigned\s+short/, "uint16"),

    unsigned_long_int: _ => choice(/unsigned\s+long/, "uint32"),

    unsigned_longlong_int: _ => choice(/unsigned\s+long\s+long/, "uint64"),

    floating_pt_type: _ => choice("float", "double", /long\s+double/),
  },
});
