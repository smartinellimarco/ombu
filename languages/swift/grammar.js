// https://docs.swift.org/swift-book/documentation/the-swift-programming-language/summaryofthegrammar
module.exports = grammar(upstream, {
  name: "swift",

  externals: ($, original) => original.concat([$._in_string]),

  conflicts: ($, original) =>
    original.concat([
      [$.open_end_range_expression, $.range_expression, $._endless_range],
      [$.parameter_modifier, $._nonsending],
      [$._unary_expression, $._negated_name],
      [$._unannotated_type, $._tuple_item],
      [$._tuple_type_item_identifier, $._tuple_item],
      [$.tuple_type, $.tuple_expression, $._tuple_pattern],
      [$._contextual_simple_identifier, $.function_modifier],
      [
        $._lambda_type_declaration,
        $._local_property_declaration,
        $._local_typealias_declaration,
        $._local_function_declaration,
        $._local_class_declaration,
        $._modifiers,
      ],
      [
        $._local_property_declaration,
        $._local_typealias_declaration,
        $._local_function_declaration,
        $._local_class_declaration,
        $.computed_getter,
        $.computed_modify,
        $.computed_setter,
        $._modifiers,
      ],
      [$._contextual_simple_identifier, $._attribute_argument],
      [
        $._lambda_type_declaration,
        $.switch_entry,
        $._local_property_declaration,
        $._local_typealias_declaration,
        $._local_function_declaration,
        $._local_class_declaration,
      ],
      [$._contextual_simple_identifier, $.modify_specifier],
      [$._contextual_simple_identifier, $.getter_specifier],
      [$._unary_expression, $.switch_statement],
      // case (a + 1)...b: and case (a, b):
      [$._binding_pattern_with_expr, $._tuple_item],
      // case .a..<b: and case .a(b):
      [$._case_pattern, $._implicit_member_dot],
    ]),

  rules: {
    // The text of a string can start as a comment does: "/*"
    line_string_literal: $ =>
      seq(
        '"',
        repeat(choice(field("text", $._line_string_content), $._interpolation, $._in_string)),
        '"',
      ),
    multi_line_string_literal: $ =>
      seq(
        '"""',
        repeat(
          choice(field("text", $._multi_line_string_content), $._interpolation, $._in_string),
        ),
        '"""',
      ),

    // /a\/b/
    _oneline_regex_literal: _ =>
      token(
        prec(
          -4,
          /\/([^\/\\\s]|\\[^\n])(([^\/\\\n]|\\[^\n])*([^\/\\\s]|\\[^\n]))?\//,
        ),
      ),

    // for a in 0... {}
    _for_statement_collection: ($, original) =>
      choice(original, alias($._endless_range, $.open_end_range_expression)),
    _endless_range: $ =>
      prec(10, seq(field("start", $._expression), $._three_dot_operator)),

    // Statements between braces
    _block: $ => $.block,
    block: $ => prec(2, seq("{", optional($.statements), "}")),
    function_body: $ => prec(2, seq("{", optional($.statements), "}")),
    while_statement: $ =>
      prec(
        1,
        seq(
          "while",
          field("condition", $._if_condition_sequence_item),
          repeat(seq(",", field("condition", $._if_condition_sequence_item))),
          $.block,
        ),
      ),
    repeat_while_statement: $ =>
      prec(
        1,
        seq(
          "repeat",
          $.block,
          repeat($._implicit_semi),
          "while",
          field("condition", $._plain_condition_sequence_item),
          repeat(seq(",", field("condition", $._plain_condition_sequence_item))),
        ),
      ),

    // The first case of a switch can depend on how the file is compiled. A directive after a case
    // is one of its statements.
    switch_statement: $ =>
      prec.right(
        -1,
        seq(
          "switch",
          field("expr", choice($._expression, $._condition_effect_on_name)),
          "{",
          repeat(seq($.directive, optional($._implicit_semi))),
          repeat($.switch_entry),
          "}",
        ),
      ),

    switch_entry: $ =>
      seq(
        repeat($.attribute),
        choice(
          seq("case", $._case_item, repeat(seq(",", $._case_item))),
          $.default_keyword,
        ),
        ":",
        $.statements,
      ),
    _case_item: $ =>
      seq($.switch_pattern, optional(seq($.where_keyword, $._expression))),
    control_transfer_statement: ($, original) => choice(original, "fallthrough"),

    // case .a():
    _tuple_pattern: $ =>
      seq(
        "(",
        optional(
          seq($._tuple_pattern_item, repeat(seq(",", $._tuple_pattern_item)), optional(",")),
        ),
        ")",
      ),

    _binding_pattern_with_expr: ($, original) => prec(-1, prec.dynamic(1, original)),

    // .try
    prefix_expression: $ =>
      prec.left(
        16,
        seq(
          field("operation", $._implicit_member_dot),
          field(
            "target",
            choice(
              $._expression,
              alias(choice("async", "await", "if", "switch", "try"), $.simple_identifier),
            ),
          ),
        ),
      ),

    // case .a..<b:
    _implicit_member_dot: $ => $._dot,
    _case_pattern: ($, original) => prec.dynamic(1, original),

    // (Int) -> sending A
    function_type: $ =>
      seq(
        field("params", $.tuple_type),
        optional($._async_keyword),
        optional(choice($.throws_clause, $.throws)),
        $._arrow_operator,
        optional($.parameter_modifiers),
        field("return_type", $._type),
      ),

    // a_$b, and A::b, the b of the module A
    _type_name: ($, original) =>
      choice(original, /[A-Za-z_][A-Za-z0-9_]*\$[A-Za-z0-9_$]*/),
    module_selector: $ => seq($._type_name, token.immediate("::")),
    _simple_user_type: ($, original) => seq(optional($.module_selector), original),
    macro_invocation: $ =>
      prec.right(
        -2,
        prec.dynamic(
          1,
          seq(
            $._hash_symbol,
            optional($.module_selector),
            $.simple_identifier,
            optional($.type_parameters),
            optional($.call_suffix),
          ),
        ),
      ),
    navigation_suffix: $ =>
      seq(
        $._dot,
        optional($.module_selector),
        field("suffix", choice($.simple_identifier, $.integer_literal)),
      ),

    // if unsafe a { b }
    _condition_unsafe_on_name: ($, original) =>
      choice(
        original,
        prec(
          1,
          seq(
            $._unsafe_operator,
            field(
              "expr",
              choice(
                $.simple_identifier,
                $.navigation_expression,
                alias($._negated_name, $.prefix_expression),
              ),
            ),
          ),
        ),
      ),
    _negated_name: $ =>
      seq(
        field("operation", $._prefix_unary_operator),
        field("target", choice($.simple_identifier, $.navigation_expression)),
      ),
    _condition_consume_constructor: ($, original) =>
      choice(
        original,
        prec(
          1,
          seq(
            $._consume_operator,
            field(
              "expr",
              choice($.simple_identifier, $.self_expression, $.navigation_expression),
            ),
          ),
        ),
      ),

    // if #available(OfTheProject, *) {}
    _availability_argument: ($, original) => choice(original, $.identifier),

    // (a: any A, b: B).self
    tuple_expression: $ =>
      prec.right(
        -1,
        seq(
          "(",
          optional(
            seq($._tuple_item, repeat(seq(",", $._tuple_item)), optional(",")),
          ),
          ")",
        ),
      ),
    _tuple_item: $ =>
      prec(
        -1,
        choice(
          field("value", $._expression),
          seq(
            field("name", $.simple_identifier),
            ":",
            field(
              "value",
              choice(
                $._expression,
                $.existential_type,
                $.opaque_type,
                seq(optional($.type_modifiers), $.function_type),
              ),
            ),
          ),
        ),
      ),

    // (@convention(c) (Int) -> Int).self
    _parenthesized_type: ($, original) =>
      choice(
        original,
        seq("(", optional($.type_modifiers), field("element", $.function_type), ")"),
      ),

    // (A, B??).self
    _expression: ($, original) =>
      choice(
        original,
        seq($.module_selector, $.simple_identifier),
        prec(17, seq($._expression, alias($._double_optional, "??"))),
      ),

    _contextual_simple_identifier: ($, original) =>
      choice(
        original,
        "borrow",
        "infix",
        "modify",
        "mutate",
        "postfix",
        "prefix",
        "read",
        "yielding",
      ),
    mutation_modifier: ($, original) => choice(original, "__consuming"),
    parameter_modifier: ($, original) =>
      choice(original, seq("nonisolated", "(", "nonsending", ")")),
    type_modifiers: $ =>
      repeat1(choice($.attribute, alias($._nonsending, $.parameter_modifier))),
    _nonsending: _ => seq("nonisolated", "(", "nonsending", ")"),
    _parameter_ownership_modifier: ($, original) =>
      choice(original, "__owned", "__shared", "_const"),

    // func ...(a: A, b: A)
    _referenceable_operator: ($, original) => choice(original, $._range_operator),

    modifiers: $ => seq($._modifiers, repeat(choice($._modifiers, $.directive))),
    _modifiers: $ =>
      prec.left(choice($._non_local_scope_modifier, $._locally_permitted_modifiers)),
    _locally_permitted_modifier: ($, original) =>
      choice(original, alias($._nonisolated, $.member_modifier)),
    _nonisolated: _ =>
      prec(1, seq("nonisolated", optional(seq("(", choice("nonsending", "unsafe"), ")")))),

    // @rethrows
    attribute: ($, original) => choice(original, seq("@", alias($._rethrows, $.user_type))),
    _rethrows: $ => alias($._rethrows_keyword, $.type_identifier),
    _attribute_argument: ($, original) =>
      choice(
        original,
        $.type_constraints,
        seq(
          optional(seq($.simple_identifier, ":")),
          choice("borrow", "inout", "&"),
          choice($.simple_identifier, $.self_expression),
        ),
        seq("self", ":", $._expression),
      ),

    _type_level_declaration: ($, original) => choice(original, $.diagnostic, $.macro_invocation),

    diagnostic: $ =>
      seq($._hash_symbol, choice("error", "sourceLocation", "warning"), $.value_arguments),

    // #if _runtime(_multithreaded)
    _compilation_condition: ($, original) =>
      choice(original, seq($.simple_identifier, "(", $.simple_identifier, ")")),

    _function_value_parameters: $ => repeat1($.parameters),
    parameters: $ =>
      seq(
        "(",
        optional(
          seq(
            $._function_value_parameter,
            repeat(seq(",", $._function_value_parameter)),
            optional(","),
          ),
        ),
        ")",
      ),

    // @_silgen_name("a") func b()
    function_declaration: $ =>
      prec.right(
        seq($._bodyless_function_declaration, optional(field("body", $.function_body))),
      ),

    // https://github.com/swiftlang/swift-evolution/blob/main/proposals/0507-borrow-accessors.md
    getter_specifier: $ =>
      seq(
        optional($._accessor_modifier),
        choice("get", "_read", "read", "borrow", "unsafeAddress"),
        optional($._getter_effects),
      ),
    modify_specifier: $ =>
      seq(
        optional($._accessor_modifier),
        choice("_modify", "modify", "mutate", "unsafeMutableAddress"),
      ),
    _accessor_modifier: $ =>
      choice($.mutation_modifier, "borrowing", "consuming", "yielding"),
  },
});
