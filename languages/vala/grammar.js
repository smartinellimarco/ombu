// https://gitlab.gnome.org/GNOME/vala/-/blob/main/vala/valaparser.vala
// https://gitlab.gnome.org/GNOME/vala/-/blob/main/vala/valascanner.vala

const comma_list = rule => seq(rule, repeat(seq(",", rule)));

const throws = $ => optional(seq("throws", comma_list($.type)));

const contracts = $ => repeat(seq(choice("requires", "ensures"), "(", $._expression, ")"));

const parameters = $ => seq("(", optional(comma_list($.parameter)), ")");

const type_parameters = $ => optional($.type_arguments);

module.exports = grammar(upstream, {
  name: "vala",

  conflicts: ($, original) =>
    original.concat([
      [$.type, $.array_creation_expression],
    [$.member_declaration_modifier, $.type_declaration_modifier, $.delegate_declaration_modifier, $.signal_declaration_modifier],
    [$.member_declaration_modifier, $.type_declaration_modifier, $.delegate_declaration_modifier],
    [$.member_access_expression, $.lambda_expression],
    [$._expression, $._left_contained_expression, $.element_access_expression],
    [$.lambda_expression, $.lambda_parameter],
    [$.member_declaration_modifier, $.type_declaration_modifier, $.delegate_declaration_modifier, $.signal_declaration_modifier, $.constructor_declaration_modifier],
    [$.member_declaration_modifier, $.type_declaration_modifier, $.delegate_declaration_modifier, $.constructor_declaration_modifier],
    [$.member_access_expression, $.member_initializer],
    [$.array_type, $.inline_array_type],
    ]),

  extras: $ => [/\s|\\\r?\n/, $.comment, $.directive],

  rules: {
    source_file: ($, original) => seq(optional($.shebang), original),
    shebang: _ => token(prec(2, /#![^\n]*/)),

    // 32K of an enum, double 2F1 (double a)
    enum_value: $ =>
      seq(
        repeat($._attribute_list),
        choice($.identifier, alias($._name_with_number, $.identifier)),
        optional(seq("=", $._expression)),
      ),
    _name_of_method: $ => alias($._name_with_number, $.identifier),
    _name_with_number: _ => token(prec(-1, /[0-9]+[A-Za-z_]\w*/)),

    // [ReturnsModifiedPointer ()]
    attribute: $ => seq($.identifier, optional(seq("(", optional(comma_list($.attribute_argument)), ")"))),

    type_declaration_modifier: ($, original) => choice(original, "sealed"),

    // var?, void*[]
    type: ($, original) =>
      choice(original, seq(optional(choice("unowned", "owned")), "var", optional("?")), seq("void", repeat1("*"), repeat1($.array_type))),

    // int[,], int[:uint8], int[3]?
    array_type: $ =>
      prec.right(seq("[", optional($.array_size), optional(seq(":", $.type)), "]", optional("?"))),
    array_size: $ => choice($._expression, seq(optional($._expression), repeat1(seq(",", optional($._expression))))),
    inline_array_type: $ => seq("[", optional($.array_size), optional(seq(":", $.type)), "]"),

    slice_expression: ($, original) => choice(original, ":"),

    // new int[][] { a }, new (unowned int)[1]
    array_creation_expression: $ =>
      prec.right(seq("new", choice($.type, seq("(", $.type, ")")), repeat1($.inline_array_type), optional($.initializer))),

    // a?[1], a?.b, a.b<C>
    element_access_expression: $ => seq($._contained_expression, repeat1(seq(optional("?"), $.element_access))),

    // (a, b)
    _contained_expression: ($, original) => choice(original, $.tuple_expression),
    tuple_expression: $ => seq("(", optional(seq($._expression, repeat1(seq(",", $._expression)))), ")"),

    // global::A.b ()
    member_access_expression: ($, original) => choice(original, seq("global::", $.identifier)),

    // @"a $b $(c)", @"""a "$b" """
    template_string: ($, original) =>
      choice(
        original,
        seq(
          '@"""',
          repeat(choice(token(prec(2, /([^$"]|"{1,2}[^"$])+/)), $.template_string_expression, "$$")),
          token(prec(2, '"""')),
        ),
      ),

    // A () { a = 1 }
    method_call_expression: ($, original) => prec.right(seq(original, optional($.object_initializers))),
    member_initializer: $ => seq($.identifier, "=", choice($._expression, $.member_initializer)),

    arithmetic_negation_expression: $ => prec.right(14, seq(choice("-", "+"), $._left_contained_expression)),

    integer: _ => token(seq(choice(/[1-9]\d*/, /0[0-7]*/, /0o[0-7]+/, /0b[01]+/, /0[xX][A-Fa-f0-9]+/), /[Uu]?[Ll]{0,2}/)),
    real: _ =>
      token(
        choice(
          /\d+\.\d+([eE][+-]?\d+)?[DdFf]?/,
          /\d+[eE][+-]?\d+[DdFf]?/,
          /\d+[DdFf]/,
          /0[xX][A-Fa-f0-9]+(\.[A-Fa-f0-9]+)?[pP][+-]?\d+[DdFf]?/,
        ),
      ),
    character: _ => /'([^\\'\n]|\\.[0-9A-Fa-f]*)'/,
    verbatim_string: _ => /"""([^"]|"{1,2}[^"])*""""*/,

    // In [^/] a slash doesn't end it
    regex: _ => /\/([^\\\/\n\[*]|\\.|\[([^\]\\\n]|\\.)+\])([^\\\/\n\[]|\\.|\[([^\]\\\n]|\\.)+\])*\/[a-z]*/,

    lambda_expression: $ =>
      seq(
        choice($.lambda_parameter, $.identifier, seq("(", optional(comma_list(choice($.lambda_parameter, $.identifier))), ")")),
        "=>",
        choice($._expression, $.block),
      ),
    lambda_parameter: $ => seq(choice("out", "ref"), $.identifier),

    creation_method_declaration: $ =>
      seq(
        optional($.access_modifier),
        repeat($.member_declaration_modifier),
        $.symbol,
        parameters($),
        throws($),
        contracts($),
        choice($.block, ";"),
      ),

    delegate_declaration_modifier: _ => choice("extern", "static"),
    delegate_declaration: $ =>
      seq(
        optional($.access_modifier),
        repeat($.delegate_declaration_modifier),
        "delegate",
        $.type,
        $.symbol,
        type_parameters($),
        parameters($),
        throws($),
        ";",
      ),

    method_declaration: $ =>
      seq(
        optional($.access_modifier),
        repeat($.member_declaration_modifier),
        $.type,
        choice($.symbol, alias($._name_of_method, $.symbol)),
        type_parameters($),
        parameters($),
        throws($),
        contracts($),
        choice($.block, ";"),
      ),

    field_declaration: $ =>
      seq(
        optional($.access_modifier),
        repeat($.member_declaration_modifier),
        $.type,
        comma_list(seq($.identifier, optional($.inline_array_type), optional(seq("=", $._expression)))),
        ";",
      ),

    // get, protected set, owned get, set construct
    property_accessor: $ =>
      seq(
        repeat($._attribute_list),
        optional($.access_modifier),
        optional(choice("owned", "unowned")),
        choice("get", seq("set", optional("construct")), seq("construct", optional("set"))),
        choice(";", $.block),
      ),

    local_function_declaration: $ =>
      seq(
        repeat($.member_declaration_modifier),
        $.type,
        $.identifier,
        type_parameters($),
        parameters($),
        throws($),
        contracts($),
        $.block,
      ),

    block: $ => seq("{", repeat($._in_a_block), "}"),
    switch_section: $ => seq(choice(seq("case", comma_list($._expression)), "default"), ":", repeat($._in_a_block)),
    _in_a_block: $ =>
      choice(
        $._statement,
        $.local_declaration,
        $.local_function_declaration,
        alias($._local_constant_declaration, $.constant_declaration),
      ),
    _local_constant_declaration: $ =>
      seq(
        "const",
        $.type,
        comma_list(seq($.identifier, optional($.inline_array_type), "=", $._expression)),
        ";",
      ),

    // var (a, b) = c;
    assignment: ($, original) =>
      choice(original, prec.dynamic(20, seq("(", comma_list($.identifier), ")", "=", $._expression))),

    // with (var a = b) {}
    with_statement: $ =>
      seq("with", "(", choice($._expression, seq($.type, $.identifier, "=", $._expression)), ")", $._statement),

    lock_statement: $ =>
      choice(seq("lock", "(", $._expression, ")", $._statement), seq("unlock", "(", $._expression, ")", ";")),

    // #if !A && B
    directive: $ =>
      seq(alias(/#[\t ]*/, "#"), choice($.if_directive, $.elif_directive, $.else_directive, $.endif_directive)),
    if_directive: ($, original) => seq(original, $._end_of_line),
    elif_directive: ($, original) => seq(original, $._end_of_line),
    _end_of_line: _ => token.immediate(/[ \t]*\r?\n/),
    _preprocessor_expression: $ =>
      choice(
        seq("(", $._preprocessor_expression, ")"),
        $.identifier,
        $.literal,
        prec.right(4, seq("!", $._preprocessor_expression)),
        prec.left(3, seq($._preprocessor_expression, choice("==", "!="), $._preprocessor_expression)),
        prec.left(2, seq($._preprocessor_expression, "&&", $._preprocessor_expression)),
        prec.left(1, seq($._preprocessor_expression, "||", $._preprocessor_expression)),
      ),
  },
});
