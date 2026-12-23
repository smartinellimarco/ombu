// https://mint-lang.com/reference, and the parser of its compiler: https://github.com/mint-lang/mint/tree/master/src/parsers
const commas = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

const block = rule => seq("{", rule, "}");

module.exports = grammar({
  name: "mint",

  // `<` opens a tag, or is less than. A selector of CSS has a `{` after it, and a property a `;`.
  externals: $ => [$._less, $.selector, $.heredoc_start, $.heredoc_content, $.heredoc_end, $._recovering],

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  supertypes: $ => [$._definition, $._expression, $._pattern],

  conflicts: $ => [[$.css_branch], [$.type_path], [$.record, $.map], 
    [$._expression, $._pattern],
  ],

  rules: {
    source_file: $ => repeat($._definition),

    _definition: $ =>
      choice(
        $.component_definition,
        $.module_definition,
        $.store_definition,
        $.provider_definition,
        $.type_definition,
        $.suite_definition,
        $.routes_definition,
        $.locale_definition,
      ),

    component_definition: $ =>
      seq(
        optional("global"),
        optional("async"),
        "component",
        field("name", $.type_path),
        field("body", alias($._component_body, $.body)),
      ),

    _component_body: $ =>
      block(
        repeat(
          choice(
            $.property_definition,
            $.style_definition,
            $.connect,
            $.use,
            $.with_definition,
            $._member,
          ),
        ),
      ),

    module_definition: $ => seq("module", field("name", $.type_path), field("body", $.body)),

    store_definition: $ => seq("store", field("name", $.type_path), field("body", $.body)),

    provider_definition: $ =>
      seq("provider", field("name", $.type_path), ":", field("subscription", $.type_path), field("body", $.body)),

    body: $ => block(repeat($._member)),

    _member: $ =>
      choice(
        $.constant_definition,
        $.function_definition,
        $.get_definition,
        $.signal_definition,
        $.state_definition,
      ),

    suite_definition: $ =>
      seq(
        "suite",
        field("name", $.string),
        field("body", alias($._suite_body, $.body)),
      ),

    _suite_body: $ => block(repeat(choice($.test, $._member))),

    test: $ => seq("test", field("name", $.string), field("body", $.block)),

    // Types

    type_definition: $ =>
      prec.right(
        seq(
          "type",
          field("name", $.type_path),
          optional(field("parameters", $.type_parameters)),
          optional(field("body", choice($.field_list, $.variant_list))),
        ),
      ),

    type_parameters: $ => seq("(", commas($.type_variable), ")"),

    field_list: $ => block(commas($.field_definition)),

    field_definition: $ =>
      seq(field("name", $.identifier), ":", field("type", $._type), optional(seq("using", field("key", $.string)))),

    variant_list: $ => block(repeat1($.variant)),

    variant: $ =>
      seq(
        field("name", $.type_identifier),
        optional(field("parameters", alias($._variant_parameters, $.type_arguments))),
      ),

    _variant_parameters: $ => seq("(", commas(choice($.field_definition, $._type)), ")"),

    _type: $ => choice($.type, $.type_variable),

    type: $ =>
      prec.right(
        seq(
          field("name", $.type_path),
          optional(field("arguments", $.type_arguments)),
          optional(seq("with", choice("*", block(commas($.argument))))),
        ),
      ),

    type_path: $ => seq($.type_identifier, repeat(seq(token.immediate("."), $.type_identifier))),

    type_arguments: $ => seq("(", commas($._type), ")"),

    type_variable: $ => $.identifier,

    // What a component, a module and a store have

    property_definition: $ =>
      seq("property", field("name", $.identifier), optional($._typed), optional($._default)),

    state_definition: $ => seq("state", field("name", $.identifier), optional($._typed), $._default),

    with_definition: $ => seq("with", field("name", $.identifier), $._typed, optional($._default)),

    _typed: $ => seq(":", field("type", $._type)),

    _default: $ => seq("=", field("value", $._expression)),

    constant_definition: $ => seq("const", field("name", $.constant), "=", field("value", $._expression)),

    get_definition: $ => seq("get", field("name", $.identifier), optional($._typed), field("body", $.block)),

    signal_definition: $ => seq("signal", field("name", $.identifier), $._typed, field("body", $.block)),

    function_definition: $ =>
      seq(
        "fun",
        field("name", $.identifier),
        optional(field("parameters", $.parameters)),
        optional($._typed),
        field("body", $.block),
      ),

    parameters: $ => seq("(", commas($.argument), ")"),

    argument: $ => seq(field("name", $.identifier), $._typed, optional($._default)),

    connect: $ => seq("connect", field("store", $.type_path), "exposing", block(commas($.exposed))),

    exposed: $ =>
      seq(field("name", choice($.identifier, $.constant)), optional(seq("as", field("alias", $.identifier)))),

    use: $ =>
      prec.right(
        seq(
          "use",
          field("provider", $.type_path),
          field("record", $.record),
          optional(seq("when", field("condition", $.block))),
        ),
      ),

    // Routes and languages

    routes_definition: $ => seq("routes", field("body", alias($._routes_body, $.body))),

    _routes_body: $ => block(repeat($.route)),

    route: $ =>
      seq(
        field("path", choice("*", $.path)),
        optional(field("parameters", $.parameters)),
        optional("await"),
        field("body", $.block),
      ),

    path: _ => /\/[^\s{(]*/,

    locale_definition: $ =>
      seq("locale", field("name", $.identifier), field("body", $.record)),

    // Styles

    style_definition: $ =>
      seq(
        "style",
        field("name", $._dashed_name),
        optional(field("parameters", $.parameters)),
        field("body", $.css_block),
      ),

    _dashed_name: $ => choice($.identifier, alias($._dashed, $.identifier)),

    _dashed: _ => /[a-z][A-Za-z0-9]*(-[A-Za-z0-9-]*)+/,

    css_block: $ => block(repeat($._css_node)),

    _css_node: $ =>
      choice(
        $.css_property,
        $.css_rule,
        $.css_at_rule,
        alias($.css_if, $.if_expression),
        alias($.css_case, $.case_expression),
      ),

    css_property: $ => seq(field("name", $.property_name), ":", field("value", $.css_value), ";"),

    property_name: _ => /-?-?[a-z][a-z0-9-]*/,

    css_value: $ =>
      repeat1(
        choice(
          $.string,
          alias($.css_string, $.string),
          $.interpolation,
          $.css_number,
          $.css_color,
          $.css_function,
          $.css_word,
          $.css_important,
          $.css_sign,
        ),
      ),

    css_number: $ => seq(/[+-]?([0-9]+(\.[0-9]+)?|\.[0-9]+)/, optional($.unit)),

    unit: _ => token.immediate(/[a-z]+|%/),

    css_color: _ => /#[0-9a-fA-F]+/,

    css_function: $ => seq($.css_word, alias(token.immediate("("), "(")),

    css_word: _ => /-?-?[a-zA-Z_][a-zA-Z0-9_-]*/,

    css_string: _ => /'[^'\n]*'/,

    css_sign: _ => /[,\/()+*%:=<>?&|.-]/,

    css_important: _ => /!\s*important/,

    css_rule: $ => seq($.selector, repeat(seq(",", $.selector)), field("body", $.css_block)),

    css_at_rule: $ => seq($.at_keyword, optional($.at_query), field("body", $.css_block)),

    at_keyword: _ => /@[a-z-]+/,

    at_query: _ => /[^\s{][^{]*/,

    css_if: $ =>
      seq(
        "if",
        field("condition", choice($.let_expression, $._expression)),
        field("consequence", $.css_block),
        optional(seq("else", field("alternative", choice(alias($.css_if, $.if_expression), $.css_block)))),
      ),

    css_case: $ =>
      seq("case", field("subject", $._expression), block(repeat(alias($.css_branch, $.case_branch)))),

    css_branch: $ =>
      seq(
        optional($._patterns),
        "=>",
        choice($.css_block, repeat($.css_property)),
      ),

    // Statements

    block: $ =>
      prec.right(seq(block(repeat1($._statement)), optional(seq("or", field("fallback", $._expression))))),

    _statement: $ => choice($.let_expression, $.or_return, $._expression),

    let_expression: $ =>
      prec.right(seq("let", field("pattern", $._pattern), "=", field("value", $._expression), optional($._or_return))),

    or_return: $ => seq($._expression, $._or_return),

    _or_return: $ => prec.right(seq("or", "return", $._expression)),

    // Expressions

    _expression: $ =>
      choice(
        $.identifier,
        $.type_identifier,
        $.constant,
        $.discard,
        $.number,
        $.boolean,
        $.string,
        $.regexp,
        $.js,
        $.here_document,
        $.locale_key,
        $.env,
        $.directive,
        $.array,
        $.tuple,
        $.record,
        $.record_update,
        $.map,
        $.block,
        $.parenthesized_expression,
        $.inline_function,
        $.field_access,
        $.state_setter,
        $.unary_expression,
        $.binary_expression,
        $.access,
        $.call,
        $.index,
        $.if_expression,
        $.for_expression,
        $.case_expression,
        $.with_expression,
        $.decode_expression,
        $.next_expression,
        $.keyword_expression,
        $.html_element,
        $.html_fragment,
      ),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    inline_function: $ =>
      seq(field("parameters", $.parameters), optional($._typed), field("body", $.block)),

    unary_expression: $ => prec(17, seq(field("operator", choice("!", "-")), field("operand", $._expression))),

    binary_expression: $ =>
      choice(
        ...[
          ["|>", 1],
          ["or", 1],
          ["||", 5],
          ["&&", 6],
          ["!=", 10],
          ["==", 10],
          ["<=", 11],
          [alias($._less, "<"), 11],
          [">=", 11],
          [">", 11],
          ["-", 13],
          ["+", 13],
          ["*", 14],
          ["/", 14],
          ["%", 14],
          ["**", 15],
        ].map(([operator, precedence]) =>
          prec.left(
            precedence,
            seq(field("left", $._expression), field("operator", operator), field("right", $._expression)),
          ),
        ),
      ),

    access: $ =>
      prec(
        20,
        seq(
          field("object", $._expression),
          token.immediate("."),
          field("field", choice($.identifier, $.type_identifier, $.constant)),
        ),
      ),

    call: $ => prec(20, seq(field("function", $._expression), field("arguments", $.arguments))),

    arguments: $ => seq(alias(token.immediate("("), "("), commas(choice($.field, $._expression)), ")"),

    index: $ => prec(20, seq(field("object", $._expression), token.immediate("["), $._expression, "]")),

    // `.name` and `.name(User)`, the function that gets a field
    field_access: $ =>
      prec.right(seq(".", field("field", $.identifier), optional(seq(token.immediate("("), $._type, ")")))),

    state_setter: $ => prec.right(seq("->", $._expression)),

    if_expression: $ =>
      prec.right(
        seq(
          "if",
          field("condition", choice($.let_expression, $._expression, seq("(", $.let_expression, ")"))),
          field("consequence", $.block),
          optional(seq("else", field("alternative", choice($.if_expression, $.block)))),
        ),
      ),

    for_expression: $ =>
      prec.right(
        seq(
          "for",
          choice($._for_clause, seq("(", $._for_clause, ")")),
          field("body", $.block),
          optional(seq("when", field("condition", $.block))),
        ),
      ),

    _for_clause: $ => seq(commas(field("pattern", $._pattern)), "of", field("subject", $._expression)),

    case_expression: $ => seq("case", field("subject", $._expression), block(repeat($.case_branch))),

    // With no pattern it is the one for the rest.
    case_branch: $ =>
      seq(
        optional($._patterns),
        "=>",
        field("value", $._expression),
      ),

    _patterns: $ => seq(field("pattern", $._pattern), repeat(seq("|", field("pattern", $._pattern)))),

    with_expression: $ => seq("with", commas($.argument), field("body", $.block)),

    decode_expression: $ => prec.right(seq("decode", optional($._expression), "as", field("type", $._type))),

    next_expression: $ => seq("next", $.record),

    keyword_expression: $ =>
      prec.right(
        2,
        choice(
          seq(choice("await", "defer", "emit", "encode", "provide"), $._expression),
          seq(choice("dbg", "dbg!"), optional($._expression)),
        ),
      ),

    // Patterns

    _pattern: $ =>
      choice(
        $.identifier,
        $.discard,
        $.number,
        $.boolean,
        $.string,
        $.array_pattern,
        $.tuple_pattern,
        $.record_pattern,
        $.type_pattern,
      ),

    array_pattern: $ => seq("[", commas(choice($.spread, $._pattern)), "]"),

    spread: $ => seq("...", choice($.identifier, $.discard)),

    tuple_pattern: $ => block(commas($._pattern)),

    record_pattern: $ => block(seq($.field_pattern, repeat(seq(",", $.field_pattern)), optional(","))),

    field_pattern: $ => seq(field("name", $.identifier), ":", field("value", $._pattern)),

    type_pattern: $ =>
      seq(field("name", $.type_path), optional(seq(alias(token.immediate("("), "("), commas($._pattern), ")"))),

    // Literals

    array: $ => prec.right(seq("[", commas($._expression), "]", optional(seq("of", field("type", $._type))))),

    tuple: $ => block(seq($._expression, ",", commas($._expression))),

    record: $ => block(commas($.field)),

    record_update: $ => block(seq(field("record", $._expression), "|", commas($.field))),

    field: $ => seq(field("name", $.identifier), ":", field("value", $._expression)),

    map: $ =>
      prec.right(
        seq(
          block(commas($.entry)),
          optional(seq("of", field("key", $._type), "=>", field("value", $._type))),
        ),
      ),

    entry: $ => seq(field("key", $._expression), "=>", field("value", $._expression)),

    // With a `\` between them, two strings are one.
    string: $ => prec.right(seq($._string, repeat(seq("\\", $._string)))),

    _string: $ =>
      seq(
        '"',
        repeat(choice($.escape_sequence, $.interpolation, token.immediate(prec(1, /[^"\\#]+/)), token.immediate("#"))),
        '"',
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\}|[^u])/)),

    interpolation: $ => seq("#{", $._expression, "}"),

    number: _ => /[0-9]+(\.[0-9]+)?/,

    boolean: _ => choice("true", "false"),

    regexp: $ => seq(token(prec(-1, "/")), $.regexp_pattern, token.immediate("/"), optional($.regexp_flags)),

    regexp_pattern: _ => token.immediate(prec(1, /([^\/\\\n*]|\\.)([^\/\\\n]|\\.)*/)),

    regexp_flags: _ => token.immediate(/[gimsuy]+/),

    js: $ =>
      prec.right(
        seq(
          "`",
          repeat(choice($.js_content, $.js_interpolation)),
          "`",
          optional(seq("as", field("type", $._type))),
        ),
      ),

    js_content: _ => token(prec(-1, /([^`#\\]|\\[^\n]|\\\n|#[^{`])+/)),

    js_interpolation: $ => seq("#{", choice($.builtin, $._expression), "}"),

    builtin: _ => /%[a-zA-Z]+%/,

    here_document: $ =>
      seq(
        $.heredoc_start,
        $.heredoc_name,
        optional(seq(token.immediate("("), "highlight", ")")),
        repeat(choice($.heredoc_content, $.interpolation)),
        $.heredoc_end,
      ),

    heredoc_name: _ => token.immediate(/[A-Za-z_][A-Za-z0-9_]*/),

    locale_key: _ => token(prec(-1, /:[a-z][A-Za-z0-9.]*/)),

    env: _ => /@[A-Z][A-Z0-9_]*/,

    directive: $ =>
      choice(
        seq(
          field("name", alias(choice("@asset", "@svg", "@inline", "@highlight-file"), $.directive_name)),
          "(",
          field("path", alias($._file_path, $.path)),
          ")",
        ),
        seq(field("name", alias("@size", $.directive_name)), "(", $.identifier, ")"),
        seq(
          field("name", alias(choice("@format", "@highlight"), $.directive_name)),
          optional(seq("<", field("language", $.identifier), ">")),
          field("body", $.block),
        ),
      ),

    _file_path: _ => token(prec(1, /[^()\s"][^()\n]*/)),

    discard: _ => "_",

    // HTML

    html_element: $ => choice(seq($.start_tag, repeat($._expression), $.end_tag), $.self_closing_tag),

    html_fragment: $ => seq("<>", repeat($._expression), "</>"),

    start_tag: $ => seq($._tag_start, ">"),

    self_closing_tag: $ => seq($._tag_start, "/>"),

    end_tag: $ => seq("</", field("name", choice($.tag_name, $.type_path)), ">"),

    _tag_start: $ =>
      seq(
        "<",
        field("name", choice($.tag_name, $.type_path)),
        repeat($.applied_style),
        optional(seq("as", field("reference", $.identifier))),
        repeat($.attribute),
      ),

    tag_name: _ => /[a-z][A-Za-z0-9-]*/,

    applied_style: $ =>
      seq(token.immediate("::"), field("name", $._dashed_name), optional(field("arguments", $.arguments))),

    attribute: $ =>
      seq(
        field("name", $.attribute_name),
        "=",
        field("value", choice($.string, $.array, $.block, $.html_fragment)),
      ),

    attribute_name: _ => /[a-z][A-Za-z0-9:-]*/,

    // Names

    identifier: _ => /[a-z][A-Za-z0-9_]*/,

    constant: _ => /[A-Z][A-Z0-9_]*/,

    type_identifier: _ => /[A-Z][A-Za-z0-9_]*/,

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),
  },
});
