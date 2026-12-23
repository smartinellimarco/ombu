// https://angular.dev/guide/templates
// The elements are the ones of https://github.com/tree-sitter/tree-sitter-html, and the scanner is of the
// repository. An expression has the precedences of
// https://github.com/angular/angular/blob/main/packages/compiler/src/expression_parser/parser.ts
const PREC = {
  arrow: 0,
  assignment: 0,
  ternary: 1,
  pipe: 2,
  pipe_call: 3,
  or: 4,
  and: 5,
  nullish: 6,
  equality: 7,
  relation: 8,
  sum: 9,
  product: 10,
  power: 11,
  unary: 12,
  postfix: 13,
};

const list = rule => seq(rule, repeat(seq(",", rule)), optional(","));

module.exports = grammar({
  name: "angular",

  word: $ => $.identifier,

  extras: $ => [$.comment, /\s+/],

  externals: $ => [
    $._start_tag_name,
    $._script_start_tag_name,
    $._style_start_tag_name,
    $._end_tag_name,
    $.erroneous_end_tag_name,
    "/>",
    $._implicit_end_tag,
    $.raw_text,
    $.comment,
    $._interpolation_start,
    $._interpolation_end,
    $._control_flow_start,
    $._empty_quoted_string,
  ],

  // `(a)` is a group until its `=>`.
  conflicts: $ => [[$.arrow_function_parameters, $._expression]],

  rules: {
    document: $ => repeat($._node),

    _node: $ =>
      choice(
        $.doctype,
        $.entity,
        $.text,
        // One that starts no entity and no block.
        alias(token(prec(-1, /[&@>]/)), $.text),
        $.element,
        $.script_element,
        $.style_element,
        $.erroneous_end_tag,
        $.interpolation,
        $.icu_expression,
        $._statement,
      ),

    doctype: $ => seq("<!", alias(/[Dd][Oo][Cc][Tt][Yy][Pp][Ee]/, "doctype"), /[^>]+/, ">"),

    entity: _ => /&(#([xX][0-9a-fA-F]{1,6}|[0-9]{1,5})|[A-Za-z]{1,30});?/,

    text: _ => /[^<>@{}&\s]([^<>@{}&]*[^<>@{}&\s])?/,

    // Elements

    element: $ =>
      choice(seq($.start_tag, repeat($._node), choice($.end_tag, $._implicit_end_tag)), $.self_closing_tag),

    script_element: $ => seq(alias($.script_start_tag, $.start_tag), optional($.raw_text), $.end_tag),

    style_element: $ => seq(alias($.style_start_tag, $.start_tag), optional($.raw_text), $.end_tag),

    start_tag: $ => seq("<", alias($._start_tag_name, $.tag_name), repeat($.attribute), ">"),

    script_start_tag: $ => seq("<", alias($._script_start_tag_name, $.tag_name), repeat($.attribute), ">"),

    style_start_tag: $ => seq("<", alias($._style_start_tag_name, $.tag_name), repeat($.attribute), ">"),

    self_closing_tag: $ => seq("<", alias($._start_tag_name, $.tag_name), repeat($.attribute), "/>"),

    end_tag: $ => seq("</", alias($._end_tag_name, $.tag_name), ">"),

    erroneous_end_tag: $ => seq("</", $.erroneous_end_tag_name, ">"),

    // Attributes

    attribute: $ =>
      choice(
        seq($.attribute_name, optional(seq("=", choice($.attribute_value, $.quoted_attribute_value)))),
        $.property_binding,
        $.event_binding,
        $.two_way_binding,
        $.structural_directive,
        $.template_reference,
        $.template_variable,
      ),

    attribute_name: _ => /[^<>"'\/=\s*#\[\]()][^<>"'\/=\s\[\]()]*/,

    attribute_value: _ => /[^<>"'=\s]+/,

    quoted_attribute_value: $ =>
      choice(
        seq('"', repeat(choice(alias(/([^"{]|\{[^"{])+/, $.attribute_value), $.interpolation)), '"'),
        seq("'", repeat(choice(alias(/([^'{]|\{[^'{])+/, $.attribute_value), $.interpolation)), "'"),
      ),

    // [class.wide]="a", [style.width.px]="b", [@fade]="c"
    property_binding: $ => seq("[", choice($.binding_name, $.class_binding), "]", optional($._binding)),

    event_binding: $ => seq("(", $.binding_name, ")", optional($._binding)),

    two_way_binding: $ => seq("[(", $.binding_name, ")]", optional($._binding)),

    _binding: $ =>
      seq(
        "=",
        choice('""', "''", seq('"', $._statements, '"'), seq("'", $._statements, "'"), alias(/[\w$]+/, $.identifier)),
      ),

    _statements: $ => seq($._expression, repeat(seq(";", optional($._expression)))),

    binding_name: $ =>
      seq(
        optional("@"),
        alias($._binding_part, $.identifier),
        repeat(seq(".", choice(alias($._binding_part, $.identifier), $.style_unit))),
      ),

    _binding_part: _ => /[^\s.@"'=\[\]()]+/,

    style_unit: _ => choice("%", "ch", "deg", "em", "fr", "ms", "pt", "px", "rem", "s", "vh", "vw"),

    class_binding: $ => seq(alias("class", $.identifier), optional(seq(".", $.class_name))),

    // Those of Tailwind have brackets: data-[size='large']:p-8
    class_name: _ => /([^\s\[\]]|\[[^\]]*\])+/,

    // #name="exported"
    template_reference: $ =>
      seq(
        "#",
        field("name", $.identifier),
        optional(seq("=", choice($.attribute_value, $.quoted_attribute_value))),
      ),

    // let-row="value"
    template_variable: $ =>
      seq(
        token(prec(1, "let-")),
        field("name", alias(token.immediate(/[\w$-]+/), $.identifier)),
        optional(seq("=", choice($.attribute_value, $.quoted_attribute_value))),
      ),

    // *ngFor="let a of b; index as i; trackBy: c"
    // https://angular.dev/guide/directives/structural-directives#structural-directive-syntax-reference
    structural_directive: $ =>
      seq(
        "*",
        field("name", alias($.attribute_name, $.identifier)),
        optional(
          seq("=", choice('""', "''", seq('"', $._structural_value, '"'), seq("'", $._structural_value, "'"))),
        ),
      ),

    _structural_value: $ =>
      seq(
        choice($.structural_let, seq($._expression, optional($._alias))),
        repeat(seq(optional(choice(";", ",")), choice($.structural_let, $.structural_key, $.structural_alias))),
        optional(";"),
      ),

    structural_let: $ =>
      seq("let", field("name", $.identifier), optional(seq("=", field("value", $.identifier)))),

    structural_key: $ =>
      seq(field("name", $.identifier), optional(":"), field("value", $._expression), optional($._alias)),

    structural_alias: $ => seq(field("name", $.identifier), $._alias),

    _alias: $ => seq("as", field("alias", $.identifier)),

    // Blocks

    _statement: $ =>
      choice(
        $.if_statement,
        $.else_if_statement,
        $.else_statement,
        $.for_statement,
        $.empty_statement,
        $.switch_statement,
        $.defer_statement,
        $.placeholder_statement,
        $.loading_statement,
        $.error_statement,
        $.let_statement,
      ),

    statement_block: $ => seq("{", repeat($._node), "}"),

    if_statement: $ => seq("@if", $.if_condition, field("body", $.statement_block)),

    else_if_statement: $ => seq("@else", "if", $.if_condition, field("body", $.statement_block)),

    else_statement: $ => seq("@else", field("body", $.statement_block)),

    if_condition: $ =>
      seq("(", field("condition", $._expression), optional(seq(";", $._alias)), optional(";"), ")"),

    for_statement: $ => seq("@for", $.for_declaration, field("body", $.statement_block)),

    for_declaration: $ =>
      seq(
        "(",
        field("name", $.identifier),
        "of",
        field("value", $._expression),
        repeat(seq(";", optional(choice(seq("track", field("track", $._expression)), $._for_variables)))),
        ")",
      ),

    _for_variables: $ => seq("let", list($.for_variable)),

    for_variable: $ => seq(field("name", $.identifier), "=", field("value", $.identifier)),

    empty_statement: $ => seq("@empty", field("body", $.statement_block)),

    switch_statement: $ => seq("@switch", "(", field("value", $._expression), ")", field("body", $.switch_body)),

    switch_body: $ => seq("{", repeat(choice($.case_statement, $.default_statement)), "}"),

    // One with no body falls to the next.
    case_statement: $ =>
      seq("@case", "(", field("value", $._expression), ")", field("body", optional($.statement_block))),

    default_statement: $ => seq("@default", choice(seq("never", ";"), field("body", $.statement_block))),

    defer_statement: $ => seq("@defer", optional($.defer_triggers), field("body", $.statement_block)),

    defer_triggers: $ => seq("(", $.defer_trigger, repeat(seq(";", optional($.defer_trigger))), ")"),

    defer_trigger: $ =>
      seq(
        optional(choice("hydrate", "prefetch")),
        choice(seq("when", $._expression), seq("on", list(choice($.identifier, $.call_expression))), "never"),
      ),

    placeholder_statement: $ =>
      seq("@placeholder", optional(seq("(", $.defer_time, ")")), field("body", $.statement_block)),

    loading_statement: $ =>
      seq(
        "@loading",
        optional(seq("(", $.defer_time, repeat(seq(";", optional($.defer_time))), ")")),
        field("body", $.statement_block),
      ),

    error_statement: $ => seq("@error", field("body", $.statement_block)),

    defer_time: $ => seq(choice("after", "minimum"), $.duration),

    duration: _ => /\d+(\.\d+)?(ms|s)/,

    let_statement: $ => seq("@let", field("name", $.identifier), "=", field("value", $._expression), ";"),

    // {count, plural, =0 {none} other {some}}
    // https://unicode-org.github.io/icu/userguide/format_parse/messages
    icu_expression: $ =>
      seq("{", field("value", $._expression), ",", $.icu_clause, ",", repeat1($.icu_case), "}"),

    icu_clause: _ => choice("plural", "select", "selectordinal"),

    icu_case: $ => seq($.icu_category, "{", repeat($._node), "}"),

    icu_category: _ => /=?[\w-]+/,

    interpolation: $ =>
      seq(alias($._interpolation_start, "{{"), optional($._expression), alias($._interpolation_end, "}}")),

    // Expressions

    _expression: $ =>
      choice(
        $.pipe_expression,
        $.arrow_function,
        $.assignment_expression,
        $.ternary_expression,
        $.binary_expression,
        $.unary_expression,
        $.non_null_expression,
        $.member_expression,
        $.bracket_expression,
        $.call_expression,
        $.group,
        $.object,
        $.array,
        $.template_string,
        $.regular_expression,
        $.string,
        $.number,
        $.identifier,
      ),

    pipe_expression: $ => prec.left(PREC.pipe, seq(field("value", $._expression), "|", $.pipe_call)),

    pipe_call: $ => prec.right(PREC.pipe_call, seq(field("name", $.identifier), repeat($._pipe_argument))),

    _pipe_argument: $ => prec.right(PREC.pipe_call, seq(":", field("argument", $._expression))),

    arrow_function: $ =>
      prec.right(
        PREC.arrow,
        seq(
          field("parameters", choice($.identifier, $.arrow_function_parameters)),
          "=>",
          field("body", $._expression),
        ),
      ),

    arrow_function_parameters: $ => seq("(", optional(list($.identifier)), ")"),

    assignment_expression: $ =>
      prec.right(
        PREC.assignment,
        seq(
          field("name", $._expression),
          field("operator", choice("=", "+=", "-=", "*=", "/=", "%=", "**=", "&&=", "||=", "??=")),
          field("value", $._expression),
        ),
      ),

    ternary_expression: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $._expression),
          "?",
          field("consequence", $._expression),
          ":",
          field("alternative", $._expression),
        ),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "||"],
          [PREC.and, "&&"],
          [PREC.nullish, "??"],
          [PREC.equality, choice("==", "!=", "===", "!==")],
          [PREC.relation, choice("<", "<=", ">", ">=", "in", "instanceof")],
          [PREC.sum, choice("+", "-")],
          [PREC.product, choice("*", "/", "%")],
        ].map(([level, operator]) =>
          prec.left(level, seq(field("left", $._expression), field("operator", operator), field("right", $._expression))),
        ),
        prec.right(PREC.power, seq(field("left", $._expression), field("operator", "**"), field("right", $._expression))),
      ),

    unary_expression: $ =>
      prec.right(
        PREC.unary,
        seq(field("operator", choice("!", "+", "-", "typeof", "void")), field("value", $._expression)),
      ),

    non_null_expression: $ => prec.left(PREC.postfix, seq($._expression, "!")),

    member_expression: $ =>
      prec.left(PREC.postfix, seq(field("object", $._expression), choice(".", "?."), field("property", $.identifier))),

    bracket_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(field("object", $._expression), optional("?."), "[", field("property", $._expression), "]"),
      ),

    call_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(
          field("function", $._expression),
          field("arguments", choice(seq(optional("?."), $.arguments), $.template_string)),
        ),
      ),

    arguments: $ => seq("(", optional(list(choice($._expression, $.spread, $.duration))), ")"),

    spread: $ => seq("...", $._expression),

    group: $ => seq("(", $._expression, ")"),

    object: $ => seq("{", optional(list(choice($.pair, $.identifier, $.spread))), "}"),

    pair: $ => seq(field("key", choice($.identifier, $.string, $.number)), ":", field("value", $._expression)),

    array: $ => seq("[", optional(list(choice($._expression, $.spread))), "]"),

    template_string: $ =>
      seq(
        "`",
        repeat(
          choice(
            alias(token.immediate(prec(1, /([^`\\$]|\$[^{`\\])+/)), $.template_chars),
            alias(token.immediate("$"), $.template_chars),
            $.escape_sequence,
            $.template_substitution,
          ),
        ),
        "`",
      ),

    template_substitution: $ => seq(token.immediate("${"), $._expression, "}"),

    regular_expression: $ =>
      seq(
        "/",
        field("pattern", $.regular_expression_pattern),
        token.immediate(prec(1, "/")),
        optional(field("flags", $.regular_expression_flags)),
      ),

    regular_expression_pattern: _ => token.immediate(prec(-1, /(\[(\\.|[^\]\\\n])*\]|\\.|[^\/\\\[\n])+/)),

    regular_expression_flags: _ => token.immediate(/[dgimsuvy]+/),

    string: $ =>
      choice(
        seq('"', repeat(choice($._double_quoted_text, $.escape_sequence)), '"'),
        seq("'", repeat(choice($._single_quoted_text, $.escape_sequence)), "'"),
      ),

    _double_quoted_text: _ => token.immediate(prec(1, /[^"\\]+/)),

    _single_quoted_text: _ => token.immediate(prec(1, /[^'\\]+/)),

    escape_sequence: _ => token.immediate(/\\(u[0-9a-fA-F]{4}|[^u])/),

    number: _ => /(\d[\d_]*(\.\d*)?|\.\d+)([eE][+-]?\d+)?/,

    identifier: _ => /[a-zA-Z_$][\w$]*/,
  },
});
