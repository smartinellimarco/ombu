// inherits: _python
// https://mojolang.org/docs/reference/
//
// Python, and what Mojo adds to it.

const list = rule => seq(rule, repeat(seq(",", rule)), optional(","));

const list1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

const CONVENTIONS = ["mut", "out", "ref", "read", "var", "owned", "deinit", "inout", "borrowed", "imm"];

module.exports = grammar(with_python(upstream), {
  name: "mojo",

  conflicts: ($, original) => original.concat([[$.primary_expression, $.generic_type], [$._collection_elements, $.origin], [$.union_type, $.reference_type], [$.member_type, $.reference_type], [$.union_type, $._return_type], [$.member_type, $._return_type], [$.as_pattern, $.type], [$.function_definition], [$._parameters], [$.match_statement, $._name], [$.parameter, $._name], [$.list_splat_pattern, $.keyword_separator], [$.class_definition, $.primary_expression], [$.primary_expression, $._name], ]),

  rules: {
    identifier: _ => /[_\p{XID_Start}][_\p{XID_Continue}]*|`[^`\n]+`/,

    keyword_identifier: ($, original) =>
      choice(
        original,
        prec(
          -3,
          alias(
            choice(
              "mut", "out", "read", "owned", "deinit", "inout", "borrowed", "raises", "thin", "unified",
              "capturing", "escaping", "abi", "register_passable",
            ),
            $.identifier,
          ),
        ),
      ),

    _simple_statement: ($, original) => choice(original, $.comptime_definition, $.comptime_assertion, $.case_definition),
    _compound_statement: ($, original) => choice(original, $.comptime_block, $.guard_statement),

    // `comptime X[n: Int]: T = e`
    comptime_definition: $ =>
      seq(
        choice("comptime", "alias"),
        field("name", $._name),
        optional(field("type_parameters", $.comptime_parameters)),
        optional(seq(":", field("type", $.type))),
        optional($.where_clause),
        optional(seq("=", field("value", choice($._right_hand_side, $.reference_type)))),
      ),

    decorated_definition: ($, original) =>
      choice(
        original,
        seq(repeat1($.decorator), field("definition", choice($.comptime_definition, $.assignment)), $._newline),
      ),

    // The ones of an enum: `case some(T)`
    case_definition: $ => seq("case", field("name", $._name), optional(field("parameters", alias($._type_parameters, $.parameters)))),

    comptime_assertion: $ => seq("comptime", $.assert_statement),
    comptime_block: $ => seq("comptime", choice($.if_statement, $.for_statement, $.while_statement, $.match_statement)),

    if_statement: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._condition),
          ":",
          field("consequence", $._suite),
          repeat(field("alternative", $.elif_clause)),
          optional(field("alternative", $.else_clause)),
        ),
      ),

    elif_clause: $ =>
      seq("elif", field("condition", $._condition), ":", field("consequence", $._suite)),

    while_statement: $ =>
      prec.right(
        seq(
          "while",
          field("condition", $._condition),
          ":",
          field("body", $._suite),
          optional(field("alternative", $.else_clause)),
        ),
      ),

    _condition: $ => choice($.expression, $.case_condition),

    guard_statement: $ =>
      seq("guard", field("condition", $._condition), "else", ":", field("body", $._suite)),

    _name: $ => choice($.identifier, $.keyword_identifier),

    assignment: $ =>
      seq(
        optional(choice("var", "ref")),
        field("left", $._left_hand_side),
        choice(
          seq("=", field("right", $._right_hand_side)),
          seq(":", field("type", $.type)),
          seq(":", field("type", $.type), "=", field("right", $._right_hand_side)),
        ),
      ),

    for_statement: $ =>
      prec.right(
        seq(
          optional("async"),
          "for",
          optional(choice("var", "ref", "mut")),
          field("left", $._left_hand_side),
          "in",
          field("right", $._expressions),
          ":",
          field("body", $._suite),
          field("alternative", optional($.else_clause)),
        ),
      ),

    pattern: ($, original) => choice(original, $.call),

    // Definitions

    function_definition: $ =>
      seq(
        optional("async"),
        choice("def", "fn"),
        field("name", $._name),
        optional(field("type_parameters", $.comptime_parameters)),
        field("parameters", $.parameters),
        repeat(choice($.effect, $.captures, $.where_clause, $.accesses)),
        optional(seq("->", field("return_type", $._return_type))),
        repeat(choice($.where_clause, $.accesses)),
        ":",
        field("body", $._suite),
      ),

    _return_type: $ => choice($.type, $.reference_type),

    // ref [origin] T
    reference_type: $ => seq("ref", optional($.origin), $.type),
    origin: $ => seq("[", list($.expression), "]"),

    effect: $ =>
      prec.right(
        choice(
          seq("raises", optional($.primary_expression)),
          seq("capturing", optional($.origin)),
          "escaping",
          "thin",
          "unified",
          "register_passable",
          seq("abi", "(", $.expression, ")"),
        ),
      ),

    // {mut a, b^, ref}
    captures: $ =>
      seq("{", optional(list(choice($._name, $.transfer, $.convention, seq($.convention, $._name, optional("^"))))), "}"),

    // What it reads and writes, by origin
    accesses: $ => seq("__accesses", "(", list(seq(optional(choice("none", "read", "mut", "imm")), $.expression)), ")"),

    where_clause: $ =>
      prec.right(seq("where", $.expression, optional(seq("else", field("message", $.expression))))),

    class_definition: $ =>
      seq(
        choice("class", "struct", "trait", "extension", "union", "enum"),
        field("name", choice($._name, $.attribute)),
        optional(field("type_parameters", $.comptime_parameters)),
        optional(field("superclasses", $.argument_list)),
        repeat($.where_clause),
        ":",
        field("body", $._suite),
      ),

    comptime_parameters: $ => seq("[", optional($._parameters), "]"),

    convention: $ => prec.right(seq(choice(...CONVENTIONS), optional($.origin))),

    parameter: ($, original) => choice(original, $.receiver, $.comptime_separator),

    // `out self`
    receiver: $ => seq($.convention, choice($._name, $.list_splat_pattern)),

    comptime_separator: _ => "//",

    default_parameter: $ =>
      seq(
        optional($.convention),
        field("name", choice($._name, $.tuple_pattern)),
        "=",
        field("value", $.expression),
      ),

    typed_parameter: $ =>
      prec(
        -1,
        seq(
          optional($.convention),
          choice($._name, $.list_splat_pattern, $.dictionary_splat_pattern),
          ":",
          field("type", $.type),
          optional($.where_clause),
        ),
      ),

    typed_default_parameter: $ =>
      prec(
        -1,
        seq(
          optional($.convention),
          field("name", choice($._name, $.list_splat_pattern)),
          ":",
          field("type", $.type),
          optional($.where_clause),
          "=",
          field("value", $.expression),
        ),
      ),

    case_pattern: ($, original) => choice(original, $.member_pattern, $.comparison_pattern, $.binding_pattern),

    binding_pattern: $ => seq(choice("var", "ref"), $.identifier),

    // `case == ErrNo.EPERM | == ErrNo.EACCES:`
    comparison_pattern: $ =>
      prec.right(list1(seq(choice("==", "!=", "<", "<=", ">", ">=", "in", "is"), $.primary_expression), "|")),

    // `case .v4(address):`
    member_pattern: $ => seq(".", choice($.identifier, alias("global", $.identifier)), optional(seq("(", optional(list($.case_pattern)), ")"))),

    // Expressions

    lambda: $ =>
      prec(
        -2,
        seq(
          "lambda",
          field("parameters", optional($.lambda_parameters)),
          repeat(choice($.effect, $.captures)),
          optional(seq("->", field("return_type", $._return_type))),
          ":",
          field("body", $.expression),
        ),
      ),

    // {data = a^, size = 1}
    set: ($, original) => choice(original, seq("{", list($.keyword_argument), "}")),

    argument_list: $ => seq("(", optional(list($._argument)), ")"),

    _argument: $ =>
      choice(
        $.expression,
        $.list_splat,
        $.dictionary_splat,
        alias($.parenthesized_list_splat, $.parenthesized_expression),
        $.keyword_argument,
        $.conformance,
      ),

    // `struct A[T: AnyType](Copyable where conforms_to(T, Copyable))`
    conformance: $ => seq($.expression, $.where_clause),

    keyword_argument: $ => seq(field("name", $._name), "=", field("value", choice($.expression, $.reference_type, $.slice))),

    subscript: $ =>
      prec(
        22,
        seq(
          field("value", $.primary_expression),
          "[",
          optional(
            list(
              field(
                "subscript",
                choice(
                  $.expression, $.slice, $.keyword_argument, $.list_splat, $.dictionary_splat, $.reference_type,
                  $.comptime_separator,
                ),
              ),
            ),
          ),
          "]",
        ),
      ),

    // `if case .some(x) = y:`
    case_condition: $ => prec.right(seq("case", $.case_pattern, "=", $.expression)),

    type: $ =>
      choice($.expression, $.splat_type, $.generic_type, $.union_type, $.member_type, $.generator_type),

    generator_type: $ => prec.right(seq("__generator_type", field("type_parameters", $.comptime_parameters), $.type)),

    generic_type: $ => prec.dynamic(1, seq($.identifier, $.type_parameter)),

    splat_type: $ => prec(1, seq(choice("*", "**"), $.primary_expression)),

    type_parameter: $ => seq("[", optional(list(choice($.type, $.constrained_type, $.keyword_argument, $.comptime_separator))), "]"),

    primary_expression: ($, original) => choice(original, $.transfer, $.implicit_member, $.function_type),

    transfer: $ => prec(15, seq($.primary_expression, "^")),

    // `.always`: a member of the type that is expected
    implicit_member: $ => prec(-1, seq(".", field("attribute", choice($._name, alias("global", $.identifier))))),

    attribute: $ =>
      prec(22, seq(field("object", $.primary_expression), ".", field("attribute", choice($._name, $.integer)))),

    // def[T: AnyType](T, mut Int) raises -> Int
    function_type: $ =>
      prec.right(
        seq(
          optional("async"),
          choice("def", "fn"),
          optional(field("type_parameters", $.comptime_parameters)),
          field("parameters", alias($._type_parameters, $.parameters)),
          repeat(choice($.effect, $.captures)),
          optional(seq("->", field("return_type", $._return_type))),
        ),
      ),

    _type_parameters: $ => seq("(", optional(list($._type_parameter)), ")"),

    _type_parameter: $ =>
      choice(
        seq(optional($.convention), $.type),
        $.typed_parameter,
        $.typed_default_parameter,
        $.positional_separator,
        $.keyword_separator,
      ),
  },
});
