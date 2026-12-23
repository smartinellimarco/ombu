// https://groovy-lang.org/syntax.html
// https://github.com/apache/groovy/blob/master/src/antlr/GroovyParser.g4
//
// A name that starts in upper case is a type where two readings are possible, as in Groovy itself:
// `String a` declares, and `foo a` calls.

const PREC = {
  assign: 1,
  ternary: 2,
  implies: 3,
  or: 4,
  and: 5,
  bit_or: 6,
  bit_xor: 7,
  bit_and: 8,
  equal: 9,
  compare: 10,
  shift: 11,
  add: 12,
  multiply: 13,
  unary: 14,
  power: 15,
  not: 16,
  postfix: 17,
};

const BINARY = [
  ["==>", PREC.implies],
  ["||", PREC.or],
  ["&&", PREC.and],
  ["|", PREC.bit_or],
  ["^", PREC.bit_xor],
  ["&", PREC.bit_and],
  ["==", PREC.equal],
  ["!=", PREC.equal],
  ["===", PREC.equal],
  ["!==", PREC.equal],
  ["<=>", PREC.equal],
  ["=~", PREC.equal],
  ["==~", PREC.equal],
  ["<", PREC.compare],
  ["<=", PREC.compare],
  [">", PREC.compare],
  [">=", PREC.compare],
  ["in", PREC.compare],
  ["!in", PREC.compare],
  ["<<", PREC.shift],
  [">>", PREC.shift],
  [">>>", PREC.shift],
  ["..", PREC.shift],
  ["..<", PREC.shift],
  ["<..", PREC.shift],
  ["<..<", PREC.shift],
  ["+", PREC.add],
  ["-", PREC.add],
  ["*", PREC.multiply],
  ["/", PREC.multiply],
  ["%", PREC.multiply],
];

const ASSIGN = ["=", "+=", "-=", "*=", "/=", "%=", "**=", "<<=", ">>=", ">>>=", "&=", "|=", "^=", "?=", "??="];

const PRIMITIVES = ["boolean", "byte", "char", "double", "float", "int", "long", "short", "void"];

const UPPER = /[A-Z\u00C0-\u00D6\u00D8-\u00DE][\w$\u00C0-\u00D6\u00D8-\u00F6\u00F8-\uFFFE]*/;
const LOWER = /[a-z_$\u00DF-\u00F6\u00F8-\uFFFE][\w$\u00C0-\u00D6\u00D8-\u00F6\u00F8-\uFFFE]*/;

const list1 = rule => seq(rule, repeat(seq(",", rule)));
const list = rule => optional(seq(list1(rule), optional(",")));

module.exports = grammar({
  name: "groovy",

  externals: $ => [
    $._newline,
    $._newline_before_body,
    $._inner_semicolon,
    $._interpolation_start,
    $._interpolation_dot,
    $._recovering,
  ],

  word: $ => $._lower_name,

  extras: $ => [/\s/, /\\\r?\n/, $.line_comment, $.block_comment],

  supertypes: $ => [$.statement, $.declaration, $.expression],

  inline: $ => [$._separator],

  conflicts: $ => [[$._value, $.array_initializer], [$.array_initializer, $.closure], [$._statements], [$.constructor_declaration, $._type_name, $._name], [$._path, $._key], [$.boolean, $._key], [$.null, $._key], [$.this, $._key], [$.super, $._key], [$.primitive_type, $._key], [$.switch_case], [$._value, $.parameter], [$._value, $._command_chain], [$._path, $._command_chain], [$.enum_body], [$.constructor_declaration, $._type_name], [$._path, $.lambda_expression], [$._class_type, $.generic_type], [$.list, $.map], [$.switch_statement, $.switch_expression], [$.variable, $.parameter], [$._for_each, $._path], [$.block, $.closure], [$.parameter, $.lambda_expression], [$.parameter, $.tuple], [$.parameter, $._path], [$.qualified_name], [$._package, $._name], [$._type, $._path], [$.package_statement, $.import_statement, $._modifier], [$._type_name, $._name], [$.modifier, $._lower], [$._modifier, $._lower], [$.record_declaration, $._lower], [$.trait_declaration, $._lower], [$.synchronized_statement, $.modifier], ],

  rules: {
    source_file: $ => seq(optional($.shebang), optional($._statements)),

    shebang: $ => token(prec(1, /#![^\n]*/)),

    line_comment: $ => token(seq("//", /[^\n]*/)),

    block_comment: $ => token(seq("/*", /[^*]*\*+([^/*][^*]*\*+)*/, "/")),

    // Statements

    _statements: $ =>
      choice(
        repeat1($._separator),
        seq(repeat($._separator), $.statement, repeat(seq(repeat1($._separator), $.statement)), repeat($._separator)),
      ),

    _separator: $ => choice(";", $._newline),

    statement: $ =>
      choice(
        $.package_statement,
        $.import_statement,
        $.declaration,
        $.labeled_statement,
        $.expression_statement,
        $.if_statement,
        $.while_statement,
        $.do_statement,
        $.for_statement,
        $.switch_statement,
        $.try_statement,
        $.synchronized_statement,
        $.return_statement,
        $.throw_statement,
        $.assert_statement,
        $.break_statement,
        $.continue_statement,
      ),

    package_statement: $ => seq(repeat($.annotation), "package", $.qualified_name),

    import_statement: $ =>
      seq(
        repeat($.annotation),
        "import",
        optional("static"),
        $.qualified_name,
        optional(choice(seq(".", $.wildcard), seq("as", field("alias", $._name)))),
      ),

    wildcard: $ => "*",

    qualified_name: $ => seq($._name, repeat(seq(".", $._name))),

    labeled_statement: $ =>
      prec.right(seq(field("label", $._name), ":", optional($.statement))),

    expression_statement: $ => $._value,

    // What a statement and the right side of an assignment can be
    _value: $ => choice($.expression, $.command_expression),

    if_statement: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $.parenthesized_expression),
          field("consequence", $._body),
          optional(seq(optional(alias($._inner_semicolon, ";")), "else", field("alternative", $._body))),
        ),
      ),

    while_statement: $ =>
      seq("while", field("condition", $.parenthesized_expression), field("body", choice($._body, ";"))),

    do_statement: $ =>
      seq("do", field("body", $._body), optional($._separator), "while", field("condition", $.parenthesized_expression)),

    for_statement: $ =>
      seq("for", optional("await"), "(", choice($._for_each, $._for_steps), ")", field("body", choice($._body, ";"))),

    _for_each: $ =>
      seq(
        optional(seq($.parameter, ",")),
        repeat($._modifier),
        optional(field("type", $._type)),
        field("name", $._name),
        choice("in", ":"),
        field("collection", $.expression),
      ),

    _for_steps: $ =>
      seq(
        optional(choice($.variable_declaration, list1($.expression))),
        ";",
        optional(field("condition", $.expression)),
        ";",
        optional(list1($.expression)),
      ),

    // A `{` after these is a block: a closure there would do nothing
    _body: $ => choice($.block, $.statement),

    block: $ => prec.dynamic(1, seq("{", optional($._statements), "}")),

    switch_statement: $ => seq("switch", field("value", $.parenthesized_expression), field("body", $.switch_body)),

    switch_body: $ => seq("{", repeat($._newline), repeat($.switch_case), "}"),

    switch_case: $ =>
      seq(
        choice(seq("case", field("value", list1(choice($.expression, $.type_pattern)))), "default"),
        choice(":", "->"),
        optional($._statements),
      ),

    // `case Integer i when i > 0 ->`
    type_pattern: $ =>
      seq(field("type", $._type), field("name", $._name), optional(seq("when", field("guard", $.expression)))),

    try_statement: $ =>
      prec.right(
        seq(
          "try",
          optional($.resources),
          field("body", $.block),
          repeat($.catch_clause),
          optional($.finally_clause),
        ),
      ),

    resources: $ =>
      seq(
        "(",
        choice($.variable_declaration, $.expression),
        repeat(seq($._separator, choice($.variable_declaration, $.expression))),
        optional($._separator),
        ")",
      ),

    catch_clause: $ =>
      seq(
        "catch",
        "(",
        repeat($._modifier),
        optional(field("type", seq($._type, repeat(seq("|", $._type))))),
        field("name", $._name),
        ")",
        field("body", $.block),
      ),

    finally_clause: $ => seq("finally", field("body", $.block)),

    synchronized_statement: $ => seq("synchronized", $.parenthesized_expression, field("body", $.block)),

    return_statement: $ => prec.right(seq("return", optional($._value))),

    throw_statement: $ => seq("throw", $._value),

    assert_statement: $ =>
      seq("assert", field("condition", $.expression), optional(seq(choice(":", ","), field("message", $.expression)))),

    break_statement: $ => prec.right(seq("break", optional(field("label", $._name)))),

    continue_statement: $ => prec.right(seq("continue", optional(field("label", $._name)))),

    // Declarations

    declaration: $ =>
      choice(
        $.class_declaration,
        $.interface_declaration,
        $.trait_declaration,
        $.enum_declaration,
        $.record_declaration,
        $.annotation_declaration,
        $.method_declaration,
        $.variable_declaration,
      ),

    class_declaration: $ =>
      seq(repeat($._modifier), "class", $._class_header, field("body", $.class_body)),

    interface_declaration: $ =>
      seq(repeat($._modifier), "interface", $._class_header, field("body", $.class_body)),

    trait_declaration: $ =>
      seq(repeat($._modifier), "trait", $._class_header, field("body", $.class_body)),

    record_declaration: $ =>
      seq(
        repeat($._modifier),
        "record",
        field("name", $._type_name),
        optional($.type_parameters),
        $.parameters,
        repeat($._supertypes),
        optional($._newline_before_body),
        field("body", $.class_body),
      ),

    enum_declaration: $ =>
      seq(
        repeat($._modifier),
        "enum",
        field("name", $._type_name),
        repeat($._supertypes),
        optional($._newline_before_body),
        field("body", $.enum_body),
      ),

    annotation_declaration: $ =>
      seq(
        repeat($._modifier),
        "@interface",
        field("name", $._type_name),
        optional($._newline_before_body),
        field("body", $.class_body),
      ),

    _class_header: $ =>
      seq(
        field("name", $._type_name),
        optional($.type_parameters),
        repeat($._supertypes),
        optional($._newline_before_body),
      ),

    _supertypes: $ => choice($.extends_clause, $.implements_clause, $.permits_clause),

    extends_clause: $ => seq("extends", list1($._type)),

    implements_clause: $ => seq("implements", list1($._type)),

    permits_clause: $ => seq("permits", list1($._type)),

    class_body: $ => seq("{", optional($._members), "}"),

    enum_body: $ =>
      seq(
        "{",
        repeat($._newline),
        optional(seq($.enum_constant, repeat(seq(",", repeat($._newline), $.enum_constant)), optional(seq(",", repeat($._newline))))),
        optional(seq($._separator, optional($._members))),
        "}",
      ),

    enum_constant: $ =>
      prec.right(
        seq(repeat($.annotation), field("name", $._name), optional($.arguments), optional(field("body", $.class_body))),
      ),

    _members: $ =>
      seq(repeat($._separator), $._member, repeat(seq(repeat1($._separator), $._member)), repeat($._separator)),

    _member: $ => choice($.declaration, $.constructor_declaration, $.initializer),

    initializer: $ => seq(optional("static"), field("body", $.block)),

    constructor_declaration: $ =>
      seq(
        repeat($._modifier),
        field("name", alias($._upper, $.identifier)),
        optional($.parameters),
        optional($.throws_clause),
        optional($._newline_before_body),
        field("body", $.block),
      ),

    method_declaration: $ =>
      prec.right(
        seq(
          choice(
            seq(
              repeat($._modifier),
              optional($.type_parameters),
              field("type", $._type),
            ),
            seq(repeat1($._modifier), optional($.type_parameters)),
          ),
          field("name", choice($._name, $.string)),
          field("parameters", $.parameters),
          optional($.throws_clause),
          optional(
            choice(
              seq(optional($._newline_before_body), field("body", $.block)),
              seq("default", field("default", $.expression)),
            ),
          ),
        ),
      ),

    throws_clause: $ => seq("throws", list1($._type)),

    variable_declaration: $ =>
      prec.right(
        seq(
          choice(
            seq(repeat($._modifier), field("type", $._type)),
            repeat1($._modifier),
          ),
          choice(list1($.variable), seq($.variables, optional(seq("=", field("value", $._value))))),
        ),
      ),

    variable: $ => prec.right(seq(field("name", $._name), optional(seq("=", field("value", $._value))))),

    // `def (a, int b) = [1, 2]`
    variables: $ =>
      seq("(", list1(seq(repeat($._modifier), optional(field("type", $._type)), optional("*"), field("name", $._name))), ")"),

    parameters: $ => seq("(", list($.parameter), ")"),

    parameter: $ =>
      seq(
        repeat($._modifier),
        optional(field("type", $._type)),
        optional("..."),
        field("name", $._name),
        optional(seq("=", field("default", $.expression))),
      ),

    _modifier: $ => choice($.annotation, $.modifier, "def", "var"),

    modifier: $ =>
      choice(
        "abstract",
        "default",
        "final",
        "native",
        "non-sealed",
        "private",
        "protected",
        "public",
        "sealed",
        "static",
        "strictfp",
        "synchronized",
        "transient",
        "volatile",
      ),

    annotation: $ => prec.right(seq("@", field("name", $.qualified_name), optional($.arguments))),

    // Types

    _type: $ => choice($.primitive_type, $._class_type, $.array_type),

    _class_type: $ => choice($._type_name, $.scoped_type, $.generic_type),

    _type_name: $ => alias($._upper, $.type_identifier),

    _lower_type: $ => alias($._lower, $.type_identifier),

    primitive_type: $ => choice(...PRIMITIVES),

    scoped_type: $ =>
      prec.left(seq(choice($._type_name, $._package, $.scoped_type), ".", $._type_name)),

    _package: $ => seq(optional(seq($._package, ".")), alias($._lower, $.identifier)),

    generic_type: $ => prec.dynamic(2, seq(choice($._type_name, $.scoped_type), $.type_arguments)),

    type_arguments: $ => seq("<", optional(list1(seq(repeat($.annotation), choice($._type, $.wildcard_type)))), ">"),

    wildcard_type: $ => seq("?", optional(seq(choice("extends", "super"), $._type))),

    array_type: $ => prec.left(seq($._type, "[", "]")),

    type_parameters: $ => seq("<", list1($.type_parameter), ">"),

    type_parameter: $ => seq(field("name", $._type_name), optional(seq("extends", $._type, repeat(seq("&", $._type))))),

    // Expressions

    expression: $ =>
      choice(
        $._path,
        $.assignment_expression,
        $.binary_expression,
        $.cast_expression,
        $.instanceof_expression,
        $.lambda_expression,
        $.ternary_expression,
        $.unary_expression,
        $.update_expression,
      ),

    // What can be called, indexed and asked for a member
    _path: $ =>
      choice(
        $._name,
        $.boolean,
        $.call_expression,
        $.closure,
        $.index_expression,
        $.list,
        $.map,
        $.member_expression,
        $.new_expression,
        $.null,
        $.number,
        $.parenthesized_expression,
        $.primitive_type,
        $.string,
        $.super,
        $.switch_expression,
        $.this,
      ),

    this: $ => "this",

    super: $ => "super",

    null: $ => "null",

    boolean: $ => choice("true", "false"),

    parenthesized_expression: $ => seq("(", $._value, ")"),

    switch_expression: $ =>
      prec.dynamic(-1, seq("switch", field("value", $.parenthesized_expression), field("body", $.switch_body))),

    member_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(
          field("object", $._path),
          choice(".", "?.", "??.", "*.", ".&", "::", ".@", "?.@"),
          optional($.type_arguments),
          field("member", choice($._name, $.string, $.parenthesized_expression, "class", $.this, $.super)),
        ),
      ),

    index_expression: $ =>
      prec(PREC.postfix, seq(field("object", $._path), choice("[", "?["), list1($._element), "]")),

    call_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(field("function", $._path), choice(field("arguments", $.arguments), field("argument", $.closure))),
      ),

    arguments: $ => seq("(", choice(list($._element), $.command_expression), ")"),

    _element: $ => choice($.expression, $.entry, $.spread, $.annotation),

    spread: $ => choice(seq("*", $.expression), seq("*", ":", $.expression)),

    entry: $ => seq(field("key", $._key), ":", field("value", $.expression)),

    _key: $ =>
      choice(
        $._name,
        $.number,
        $.string,
        $.parenthesized_expression,
        alias(choice("new", "null", "super", "switch", "this", "true", "false", ...PRIMITIVES), $.identifier),
      ),

    // `foo a, b: 1`, and the chain `take 2 from 3`
    command_expression: $ =>
      prec.left(
        choice(
          seq(field("function", $._command_function), field("arguments", alias($._command_arguments, $.arguments))),
          seq(field("function", $._command_chain), field("arguments", $.arguments)),
        ),
      ),

    // What can go on with a name does: `a [1]`, `a -1` and `a / b` are no calls
    _command_function: $ =>
      prec(-1, choice($._command_name, $.member_expression, $.string, $._command_chain)),

    _command_name: $ => prec(-1, alias($._lower, $.identifier)),

    _command_chain: $ => seq(choice($.command_expression, $.call_expression, $.number), $._name),

    _command_arguments: $ => prec.right(list1(choice($.expression, $.entry))),

    new_expression: $ =>
      prec.right(
        PREC.postfix,
        seq(
          "new",
          repeat($.annotation),
          field("type", choice($.primitive_type, $._class_type, $._lower_type)),
          choice(
            seq($.arguments, optional(field("body", $.class_body))),
            seq(repeat1($.dimension), optional($.array_initializer)),
          ),
        ),
      ),

    dimension: $ => seq("[", optional($.expression), "]"),

    array_initializer: $ => seq("{", list(choice($.expression, $.array_initializer)), "}"),

    list: $ => seq("[", list(choice($.expression, $.spread, $.annotation)), "]"),

    map: $ =>
      choice(seq("[", ":", "]"), seq("[", list1(choice($.entry, $.spread)), optional(","), "]")),

    closure: $ => seq("{", optional($._closure_parameters), optional($._statements), "}"),

    _closure_parameters: $ =>
      prec.dynamic(2, seq(optional(alias($._bare_parameters, $.parameters)), "->")),

    _bare_parameters: $ => list1($.parameter),

    lambda_expression: $ =>
      prec.right(
        seq(
          field("parameters", choice($._name, $.parameters)),
          "->",
          field("body", choice($.block, $.expression)),
        ),
      ),

    unary_expression: $ =>
      choice(prec.right(PREC.not, seq(choice("!", "~"), $.expression)), prec.right(PREC.unary, seq(choice("+", "-"), $.expression))),

    update_expression: $ =>
      choice(
        prec.right(PREC.unary, seq(choice("++", "--"), $.expression)),
        prec.left(PREC.postfix, seq($.expression, choice("++", "--"))),
      ),

    binary_expression: $ =>
      choice(
        prec.right(PREC.power, seq(field("left", $.expression), field("operator", "**"), field("right", $.expression))),
        ...BINARY.map(([operator, precedence]) =>
          prec.left(
            precedence,
            seq(field("left", $.expression), field("operator", operator), field("right", $.expression)),
          ),
        ),
      ),

    instanceof_expression: $ =>
      prec.left(
        PREC.compare,
        seq(
          field("left", $.expression),
          field("operator", choice("instanceof", "!instanceof", "as")),
          choice(seq(field("type", $._type), optional(field("name", $._name))), field("type", $._lower_type)),
        ),
      ),

    cast_expression: $ =>
      prec.dynamic(1, prec.right(PREC.unary, seq("(", field("type", $._type), ")", field("value", $.expression)))),

    ternary_expression: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $.expression),
          choice(seq("?", field("consequence", $.expression), ":"), "?:", "??"),
          field("alternative", $.expression),
        ),
      ),

    assignment_expression: $ =>
      prec.right(PREC.assign, seq(field("left", choice($.expression, $.tuple)), choice(...ASSIGN), field("right", $._value))),

    // `(a, b) = [b, a]`
    tuple: $ => seq("(", $._name, repeat1(seq(",", $._name)), ")"),

    // Names

    _name: $ => alias(choice($._lower, $._upper), $.identifier),

    // Words only where a declaration can start
    _lower: $ => choice($._lower_name, "permits", "record", "sealed", "trait", "var"),

    _lower_name: $ => LOWER,

    _upper: $ => UPPER,

    // Literals

    number: $ =>
      token(
        choice(
          /0[xX][\da-fA-F_]+[gGlLiI]?/,
          /0[bB][01_]+[gGlLiI]?/,
          /\d[\d_]*(\.\d[\d_]*)?([eE][+-]?\d[\d_]*)?[gGlLiIdDfF]?/,
        ),
      ),

    string: $ =>
      choice(
        seq("'", repeat(choice(alias(token.immediate(prec(1, /[^\\'\n]+/)), $.string_content), $.escape_sequence)), "'"),
        seq(
          "'''",
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^\\']+/)), $.string_content),
              alias(token.immediate(/'/), $.string_content),
              alias(token.immediate(/''/), $.string_content),
              $.escape_sequence,
            ),
          ),
          token.immediate(prec(2, "'''")),
        ),
        seq(
          '"',
          repeat(
            choice(alias(token.immediate(prec(1, /[^\\"$\n]+/)), $.string_content), $._dollar, $.escape_sequence, $.interpolation),
          ),
          token.immediate('"'),
        ),
        seq(
          '"""',
          repeat(
            choice(
              alias(token.immediate(prec(1, /[^\\"$]+/)), $.string_content),
              alias(token.immediate(/"/), $.string_content),
              alias(token.immediate(/""/), $.string_content),
              $._dollar,
              $.escape_sequence,
              $.interpolation,
            ),
          ),
          token.immediate(prec(2, '"""')),
        ),
        // Of a regex: only the slash is escaped
        seq(
          "/",
          repeat1(
            choice(
              alias(token.immediate(prec(1, /([^\/\\$]|\\[^\/])+/)), $.string_content),
              alias(token.immediate(prec(1, "\\/")), $.escape_sequence),
              $._dollar,
              $.interpolation,
            ),
          ),
          token.immediate("/"),
        ),
        seq(
          "$/",
          repeat(
            choice(
              alias(token.immediate(prec(1, /([^\/$]|\/[^$\/])+/)), $.string_content),
              alias(token.immediate(prec(1, "/")), $.string_content),
              alias(token.immediate(prec(1, choice("$$", "$/"))), $.escape_sequence),
              $._dollar,
              $.interpolation,
            ),
          ),
          token.immediate(prec(2, "/$")),
        ),
      ),

    _dollar: $ => alias(token.immediate("$"), $.string_content),

    escape_sequence: $ => token.immediate(prec(1, /\\(u+[\da-fA-F]{4}|[0-7]{1,3}|\r?\n|[^u0-7\n])/)),

    interpolation: $ =>
      seq(
        alias($._interpolation_start, "$"),
        choice(
          seq(token.immediate("{"), optional($._closure_parameters), optional($._statements), "}"),
          $._interpolated_path,
        ),
      ),

    _interpolated_path: $ =>
      choice(
        alias(token.immediate(/[a-zA-Z_]\w*/), $.identifier),
        alias($._interpolated_member, $.member_expression),
      ),

    _interpolated_member: $ =>
      seq(
        field("object", $._interpolated_path),
        alias($._interpolation_dot, "."),
        field("member", alias(token.immediate(/[a-zA-Z_]\w*/), $.identifier)),
      ),
  },
});
