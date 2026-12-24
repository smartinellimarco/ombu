// https://www.kcl-lang.io/docs/reference/lang/spec/
//
// A Python of data. A line break divides what is inside of braces and brackets too, and there an `if` has
// a block of its own by its indentation.
const sep1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

const list = rule => optional(seq(sep1(rule, ","), optional(",")));

// What is in lines, or in one with commas
const lines = ($, one, block) => seq(repeat(choice(seq(one, choice($._newline, ",")), block)), optional(one));

const quoted = ($, quote, inside) =>
  seq(
    quote,
    repeat(choice($.interpolation, $.escape_sequence, inside)),
    alias(token.immediate(prec(quote.length, quote)), quote),
  );

const PREC = { if: 1, or: 2, and: 3, not: 4, compare: 5, "|": 6, "^": 7, "&": 8, shift: 9, add: 10, multiply: 11, unary: 12, power: 13, as: 14, postfix: 15 };

module.exports = grammar({
  name: "kcl_lang",

  externals: $ => [$._newline, $._indent, $._dedent, $._recovering],

  extras: $ => [/\s/, /\\\r?\n/, $.comment],

  word: $ => $.identifier,

  supertypes: $ => [$._expression],

  conflicts: $ => [[$._expression, $.dotted_name], [$.for_clause, $.if_expression], [$._name, $._entry], [$._expression, $._name, $._entry], [$._expression, $._entry], [$.index_signature, $.list_type], [$.if_clause, $.if_expression], [$.list, $._clause], [$.type_name, $._key], [$._type, $._key], [$.dict_type, $.config], [$.list_type, $.list], [$._entry, $.config_comprehension], [$._type, $._expression], [$._expression, $._name], ],

  rules: {
    module: $ => seq(optional($._documentation), repeat($._statement)),

    // The text a module or a schema starts with, where `${` is only text
    _documentation: $ => seq(alias($._doc, $.string), $._newline),

    _doc: _ => token(/"""([^"\\]|\\(.|\n)|""?[^"\\])*"""/),

    _statement: $ => choice(seq($._simple_statement, $._newline), $._compound_statement),

    _simple_statement: $ =>
      choice(
        $.import_statement,
        $.type_alias,
        $.attribute,
        $.assert_statement,
        $.mixin_list,
        $._expression,
      ),

    _compound_statement: $ =>
      choice(
        $.schema_statement,
        $.rule_statement,
        $.mixin_statement,
        $.protocol_statement,
        $.decorated,
        $.check_block,
        $.if_statement,
      ),

    // Statements

    import_statement: $ =>
      seq("import", field("name", $.import_path), optional(seq("as", field("alias", $.identifier)))),

    import_path: $ => seq(optional(/\.+/), sep1($.identifier, ".")),

    type_alias: $ => seq("type", field("name", $.identifier), "=", field("type", $._type)),

    // name?: str = "a"
    attribute: $ =>
      seq(
        field("name", choice($.dotted_name, $.index_signature, $.string, alias(choice("import", "not", "schema"), $.identifier))),
        choice(
          seq(optional("?"), ":", field("type", $._type), optional(seq("=", field("value", $._expression)))),
          seq(":", field("value", choice($.schema_expression, $.lambda))),
          seq(
            field(
              "operator",
              choice("=", "+=", "-=", "*=", "**=", "/=", "//=", "%=", "&=", "|=", "^=", "<<=", ">>="),
            ),
            field("value", $._expression),
          ),
        ),
      ),

    // [name: ...str]: int
    index_signature: $ =>
      seq("[", optional(seq(field("name", $.identifier), ":")), optional("..."), field("key", $._type), "]"),

    assert_statement: $ =>
      seq("assert", $._expression, optional(seq("if", $._expression)), optional(seq(",", $._expression))),

    mixin_list: $ => seq("mixin", "[", repeat(choice($.dotted_name, ",")), "]"),

    schema_statement: $ => seq("schema", $._header, ":", field("body", $.block)),

    rule_statement: $ => seq("rule", $._header, ":", field("body", $.block)),

    mixin_statement: $ => seq("mixin", $._header, ":", field("body", $.block)),

    protocol_statement: $ => seq("protocol", $._header, ":", field("body", $.block)),

    // Name[a: int](Base) for Protocol
    _header: $ =>
      seq(
        field("name", $.identifier),
        optional(field("parameters", $.parameters)),
        optional($.bases),
        optional(seq("for", field("protocol", $.dotted_name))),
      ),

    bases: $ => seq("(", list($.dotted_name), ")"),

    parameters: $ => seq("[", list($.parameter), "]"),

    parameter: $ =>
      seq(
        field("name", $.identifier),
        optional(seq(":", field("type", $._type))),
        optional(seq("=", field("default", $._expression))),
      ),

    decorated: $ =>
      seq(
        repeat1(seq($.decorator, $._newline)),
        choice($.schema_statement, $.rule_statement, $.mixin_statement, $.protocol_statement, seq($.attribute, $._newline)),
      ),

    decorator: $ => seq("@", field("name", $.dotted_name), optional($.arguments)),

    // What makes the modules writes it with nothing in it
    check_block: $ =>
      seq(
        "check",
        ":",
        choice($._newline, seq($._indent, repeat1(choice(seq($.check, $._newline), $.if_statement)), $._dedent)),
      ),

    // 0 < a if b, "message"
    check: $ =>
      prec(PREC.if + 1, seq($._expression, optional(seq("if", $._expression)), optional(seq(",", $._expression)))),

    if_statement: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._expression),
          ":",
          field("consequence", $.block),
          repeat($.elif_clause),
          optional($.else_clause),
        ),
      ),

    elif_clause: $ => seq("elif", field("condition", $._expression), ":", field("consequence", $.block)),

    else_clause: $ => seq("else", ":", field("consequence", $.block)),

    block: $ => choice(seq($._simple_statement, $._newline), seq($._indent, $._body, $._dedent)),

    _body: $ => choice($._documentation, seq(optional($._documentation), repeat1($._statement))),

    // Types

    _type: $ =>
      choice(
        $.type_name,
        $.list_type,
        $.dict_type,
        $.function_type,
        $.union_type,
        $.string,
        $.integer,
        $.float,
        $.boolean,
        $.none,
        seq("(", $._type, ")"),
      ),

    type_name: $ => $.dotted_name,

    list_type: $ => seq("[", optional($._type), "]"),

    // {str:int}
    dict_type: $ =>
      seq("{", optional(seq(choice($.index_signature, $._type), optional("?"), ":", optional($._type))), "}"),

    function_type: $ => prec.right(1, seq("(", list($._type), ")", "->", $._type)),

    union_type: $ => prec.left(seq($._type, "|", $._type)),

    // Expressions

    _expression: $ =>
      choice(
        $._name,
        $.string,
        $.integer,
        $.float,
        $.boolean,
        $.none,
        $.undefined,
        $.parenthesized_expression,
        $.selector,
        $.subscript,
        $.call,
        $.schema_expression,
        $.list,
        $.list_comprehension,
        $.config,
        $.config_comprehension,
        $.lambda,
        $.quantifier,
        $.unary_expression,
        $.binary_expression,
        $.as_expression,
        $.if_expression,
      ),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    selector: $ =>
      prec.left(PREC.postfix, seq(field("value", $._expression), choice(".", "?."), field("name", $._name))),

    subscript: $ =>
      prec.left(PREC.postfix, seq(field("value", $._expression), choice("[", "?["), choice($._expression, $.slice), "]")),

    slice: $ => seq(optional($._expression), ":", optional($._expression), optional(seq(":", optional($._expression)))),

    call: $ => prec.left(PREC.postfix, seq(field("function", $._expression), field("arguments", $.arguments))),

    arguments: $ => seq("(", list(choice($._expression, $.keyword_argument, $.pattern)), ")"),

    // matchPattern(a, ^[a-z]+$), as the tool that makes the modules of Kubernetes writes it
    pattern: _ => /\^[^\n]*\$/,

    keyword_argument: $ => seq(field("name", $.identifier), "=", field("value", $._expression)),

    // v1.Pod(1) { name = "a" }
    schema_expression: $ =>
      prec(PREC.postfix, seq(field("name", $.dotted_name), optional($.arguments), field("config", $.config))),

    dotted_name: $ => prec.left(sep1($._name, choice(".", "?."))),

    _name: $ =>
      choice(
        $.identifier,
        alias(choice("protocol", "rule", "type"), $.identifier),
        prec(-1, alias(choice("all", "any", "filter", "map"), $.identifier)),
      ),

    list: $ => seq("[", lines($, choice($._expression, $.splat), $.if_item), "]"),

    splat: $ => prec(PREC.unary, seq(choice("*", "**"), $._expression)),

    if_item: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._expression),
          ":",
          alias($._items, $.block),
          optional(choice($.if_item_else, alias($.elif_item, $.elif_clause))),
        ),
      ),

    elif_item: $ =>
      prec.right(
        seq(
          "elif",
          field("condition", $._expression),
          ":",
          alias($._items, $.block),
          optional(choice($.if_item_else, alias($.elif_item, $.elif_clause))),
        ),
      ),

    if_item_else: $ => seq("else", ":", alias($._items, $.block)),

    _items: $ =>
      prec.right(
        choice(
          seq($._indent, repeat1(choice(seq(choice($._expression, $.splat), choice($._newline, ",")), $.if_item)), $._dedent),
          seq(choice($._expression, $.splat), optional(choice($._newline, ","))),
        ),
      ),

    list_comprehension: $ => seq("[", field("body", $._expression), repeat1($._clause), optional($._newline), "]"),

    config: $ => seq("{", lines($, $._entry, $.if_entry), "}"),

    _entry: $ => choice($.entry, $.splat, alias($.identifier, $.shorthand)),

    entry: $ =>
      seq(
        field("key", choice($._key, $.index_signature)),
        optional(seq(":", field("type", $._type))),
        field("operator", choice(":", "=", "+=")),
        field("value", $._expression),
      ),

    _key: $ => choice($.dotted_name, $.string, $.integer, $.float, $.boolean, $.none, $.subscript, $.parenthesized_expression, $.selector, $.call),

    if_entry: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._expression),
          ":",
          alias($._entries, $.block),
          repeat(alias($.elif_entry, $.elif_clause)),
          optional(alias($.else_entry, $.else_clause)),
        ),
      ),

    elif_entry: $ => seq("elif", field("condition", $._expression), ":", alias($._entries, $.block)),

    else_entry: $ => seq("else", ":", alias($._entries, $.block)),

    _entries: $ =>
      prec.right(
        choice(
          seq($._indent, repeat1(choice(seq($._entry, choice($._newline, ",")), $.if_entry)), $._dedent),
          seq($._entry, optional(choice($._newline, ","))),
        ),
      ),

    config_comprehension: $ => seq("{", $.entry, repeat1($._clause), optional($._newline), "}"),

    _clause: $ => seq(optional(choice($._newline, ",")), choice($.for_clause, $.if_clause)),

    // Its precedence is the one of `a if b else c`, as only what follows tells them apart
    for_clause: $ =>
      prec(PREC.if, seq("for", sep1(field("name", $.identifier), ","), "in", field("value", $._expression))),

    if_clause: $ => prec(PREC.if, seq("if", $._expression)),

    // lambda a: int, b = 1 -> int { a + b }
    lambda: $ =>
      seq(
        "lambda",
        list($.parameter),
        optional(seq("->", field("return_type", $._type))),
        "{",
        repeat($._statement),
        optional($._simple_statement),
        "}",
      ),

    // all a in b { a > 1 }
    quantifier: $ =>
      seq(
        field("operator", choice("all", "any", "filter", "map")),
        sep1(field("name", $.identifier), ","),
        "in",
        field("value", $._expression),
        "{",
        repeat($._statement),
        optional(choice($._simple_statement, seq($._expression, "if", $._expression, optional($._newline)))),
        "}",
      ),

    unary_expression: $ =>
      choice(
        prec(PREC.not, seq(field("operator", "not"), $._expression)),
        prec(PREC.unary, seq(field("operator", choice("+", "-", "~")), $._expression)),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "or"],
          [PREC.and, "and"],
          [PREC.compare, choice("<", "<=", "==", "!=", ">=", ">", "in", seq("not", "in"), "is", seq("is", "not"))],
          [PREC["|"], "|"],
          [PREC["^"], "^"],
          [PREC["&"], "&"],
          [PREC.shift, choice("<<", ">>")],
          [PREC.add, choice("+", "-")],
          [PREC.multiply, choice("*", "/", "%", "//")],
        ].map(([precedence, operator]) =>
          prec.left(precedence, seq($._expression, field("operator", operator), $._expression)),
        ),
        prec.right(PREC.power, seq($._expression, field("operator", "**"), $._expression)),
      ),

    as_expression: $ => prec.left(PREC.as, seq($._expression, "as", field("type", $._type))),

    if_expression: $ =>
      prec.right(
        PREC.if,
        seq(
          field("consequence", $._expression),
          "if",
          field("condition", $._expression),
          "else",
          field("alternative", $._expression),
        ),
      ),

    // Tokens

    string: $ =>
      choice(
        quoted($, '"', $._double),
        quoted($, "'", $._single),
        quoted($, '"""', $._long_double),
        quoted($, "'''", $._long_single),
        alias($._raw_string, $.raw_string),
      ),

    _raw_string: _ => token(choice(/[rR]"[^"\n]*"/, /[rR]'[^'\n]*'/, /[rR]"""([^"]|"[^"]|""[^"])*"""/, /[rR]'''([^']|'[^']|''[^'])*'''/)),

    _double: _ => token.immediate(prec(1, /[^"\\$\n]+|\$/)),

    _single: _ => token.immediate(prec(1, /[^'\\$\n]+|\$/)),

    _long_double: _ => token.immediate(prec(1, /[^"\\$]+|\$|""?/)),

    _long_single: _ => token.immediate(prec(1, /[^'\\$]+|\$|''?/)),

    // ${a:.2f}
    interpolation: $ =>
      seq(token.immediate(prec(2, "${")), $._expression, optional(seq(":", alias(token.immediate(/[^}\n]+/), $.format))), "}"),

    escape_sequence: _ => token.immediate(prec(2, /\\(u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|x[0-9a-fA-F]{2}|[0-7]{1,3}|\r?\n|[^\r\n])/)),

    integer: _ => token(/0[xX][0-9a-fA-F_]+|0[oO][0-7_]+|0[bB][01_]+|[0-9][0-9_]*([numkKMGTP]|[KMGTP]i)?/),

    float: _ => token(/[0-9][0-9_]*\.[0-9_]*([eE][-+]?[0-9]+)?|\.[0-9]+([eE][-+]?[0-9]+)?|[0-9]+[eE][-+]?[0-9]+/),

    boolean: _ => choice("True", "False", "true", "false"),

    none: _ => "None",

    undefined: _ => "Undefined",

    identifier: _ => /\$?[_\p{XID_Start}][_\p{XID_Continue}]*/u,

    comment: _ => /#.*/,
  },
});
