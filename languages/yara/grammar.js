// https://yara.readthedocs.io/en/stable/writingrules.html
// https://virustotal.github.io/yara-x/docs/writing_rules/anatomy-of-a-rule/

const PREC = {
  or: 1,
  and: 2,
  not: 3,
  equal: 4,
  compare: 5,
  "|": 6,
  "^": 7,
  "&": 8,
  shift: 9,
  add: 10,
  multiply: 11,
  of: 12,
  unary: 13,
  postfix: 14,
};

const sep1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)));

module.exports = grammar({
  name: "yara",

  extras: $ => [/[\s\uFEFF]/, $.comment],

  word: $ => $.identifier,

  supertypes: $ => [$._expression],

  rules: {
    source_file: $ => repeat(choice($.import_statement, $.include_statement, $.rule_definition)),

    import_statement: $ => seq("import", $.string),

    include_statement: $ => seq("include", $.string),

    rule_definition: $ =>
      seq(
        repeat(choice("private", "global")),
        "rule",
        field("name", $.identifier),
        optional($.tags),
        field("body", $.rule_body),
      ),

    tags: $ => seq(":", repeat1($.identifier)),

    rule_body: $ =>
      seq("{", optional($.meta_section), optional($.strings_section), optional($.condition_section), "}"),

    meta_section: $ => seq("meta", ":", repeat($.meta_definition)),

    meta_definition: $ =>
      seq(field("key", $.identifier), "=", field("value", choice($.string, $.boolean, $.float, $.integer, $.negative))),

    negative: $ => seq("-", choice($.float, $.integer)),

    strings_section: $ => seq("strings", ":", repeat($.string_definition)),

    // $a = "b" wide nocase
    string_definition: $ =>
      seq(field("name", $.string_identifier), "=", field("value", choice($.string, $.hex_string, $.regex)), repeat($.modifier)),

    modifier: $ =>
      choice(
        "ascii",
        "fullword",
        "nocase",
        "private",
        "wide",
        prec.right(seq(choice("base64", "base64wide"), optional(seq("(", $.string, ")")))),
        prec.right(seq("xor", optional(seq("(", $.integer, optional(seq("-", $.integer)), ")")))),
      ),

    // { 4D 5A ?? [2-4] ( 01 | 02 03 ) }
    hex_string: $ => seq("{", repeat($._hex_token), "}"),

    _hex_token: $ => choice($.hex_byte, $.hex_wildcard, $.hex_jump, $.hex_alternative),

    hex_byte: _ => /~?[0-9a-fA-F]{2}/,

    hex_wildcard: _ => /~?([0-9a-fA-F]\?|\?[0-9a-fA-F?])/,

    hex_jump: $ => seq("[", choice($.integer, seq(optional($.integer), "-", optional($.integer))), "]"),

    hex_alternative: $ => seq("(", sep1(repeat1($._hex_token), "|"), ")"),

    condition_section: $ => seq("condition", ":", optional($._expression)),

    _expression: $ =>
      choice(
        $.binary_expression,
        $.boolean,
        $.call_expression,
        $.field_expression,
        $.float,
        $.for_expression,
        $.identifier,
        $.integer,
        $.of_expression,
        $.parenthesized_expression,
        $.regex,
        $.size,
        $.string,
        $.string_count,
        $.string_identifier,
        $.string_length,
        $.string_offset,
        $.string_place,
        $.subscript_expression,
        $.unary_expression,
        $.with_expression,
        "entrypoint",
        "filesize",
      ),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    field_expression: $ => prec(PREC.postfix, seq(field("value", $._expression), ".", field("name", $.identifier))),

    subscript_expression: $ =>
      prec(PREC.postfix, seq(field("value", $._expression), "[", field("index", $._expression), "]")),

    call_expression: $ => prec(PREC.postfix, seq(field("function", $._expression), field("arguments", $.arguments))),

    arguments: $ => seq("(", optional(sep1($._expression)), ")"),

    unary_expression: $ =>
      choice(
        prec(PREC.unary, seq(field("operator", choice("-", "~")), $._expression)),
        prec(PREC.not, seq(field("operator", choice("defined", "not")), $._expression)),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "or"],
          [PREC.and, "and"],
          [
            PREC.equal,
            choice(
              "!=",
              "==",
              "contains",
              "endswith",
              "icontains",
              "iendswith",
              "iequals",
              "istartswith",
              "matches",
              "startswith",
            ),
          ],
          [PREC.compare, choice("<", "<=", ">", ">=")],
          [PREC["|"], "|"],
          [PREC["^"], "^"],
          [PREC["&"], "&"],
          [PREC.shift, choice("<<", ">>")],
          [PREC.add, choice("+", "-")],
          [PREC.multiply, choice("*", "\\", "%")],
        ].map(([level, operator]) =>
          prec.left(level, seq(field("left", $._expression), field("operator", operator), field("right", $._expression))),
        ),
      ),

    // $a at 0, #a in (0..100)
    string_place: $ =>
      prec.right(
        PREC.of,
        choice(
          seq($.string_identifier, "at", $._expression),
          seq(choice($.string_count, $.string_identifier), "in", $.range),
        ),
      ),

    // 2 of ($a*) in (0..100)
    of_expression: $ =>
      prec.right(
        PREC.of,
        seq(
          field("quantifier", $._quantifier),
          "of",
          $._set,
          optional(choice(seq("in", $.range), seq("at", $._expression))),
        ),
      ),

    _quantifier: $ => choice($.quantifier, $.percentage, $._expression),

    quantifier: _ => choice("all", "any", "none"),

    percentage: $ => prec(PREC.of, seq($._expression, "%")),

    _set: $ => choice("them", $.set),

    set: $ => seq("(", sep1(choice($._expression, $.rule_names)), ")"),

    // Every rule whose name starts so
    rule_names: _ => /[a-zA-Z_][a-zA-Z0-9_]*\*/,

    // for any i in (1..3) : ( … ), for all of them : ( … )
    for_expression: $ =>
      seq(
        "for",
        field("quantifier", $._quantifier),
        choice(seq("of", $._set), seq(sep1(field("name", $.identifier)), "in", field("value", choice($.range, $.values, $._expression)))),
        ":",
        "(",
        field("body", $._expression),
        ")",
      ),

    range: $ => seq("(", $._expression, "..", $._expression, ")"),

    values: $ => seq("(", $._expression, repeat1(seq(",", $._expression)), ")"),

    // with a = b : ( … )
    with_expression: $ => seq("with", sep1($.declaration), ":", "(", field("body", $._expression), ")"),

    declaration: $ => seq(field("name", $.identifier), "=", field("value", $._expression)),

    string_identifier: _ => /\$[a-zA-Z0-9_]*\*?/,

    string_count: _ => /#[a-zA-Z0-9_]*/,

    string_offset: $ => prec.right(PREC.postfix, seq(alias(/@[a-zA-Z0-9_]*/, $.string_identifier), optional($._occurrence))),

    string_length: $ => prec.right(PREC.postfix, seq(alias(/![a-zA-Z0-9_]*/, $.string_identifier), optional($._occurrence))),

    _occurrence: $ => seq("[", $._expression, "]"),

    string: $ =>
      choice(
        seq('"""', repeat(choice(token.immediate(prec(1, /[^"\\]+|""?/)), $.escape_sequence)), token.immediate(prec(3, '"""'))),
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),
      ),

    escape_sequence: _ => token.immediate(/\\(x[0-9a-fA-F]{2}|[^\n])/),

    regex: $ => seq("/", $.pattern, token.immediate("/"), optional($.flags)),

    pattern: _ => token.immediate(prec(1, /([^\/\\\n*]|\\[^\n])([^\/\\\n]|\\[^\n])*/)),

    flags: _ => token.immediate(/[is]+/),

    // 10MB
    size: $ => seq($.integer, $.unit),

    unit: _ => token.immediate(/KB|MB/),

    integer: _ => /0x[0-9a-fA-F]+|0o[0-7]+|[0-9]+/,

    float: _ => /[0-9]+\.[0-9]+/,

    boolean: _ => choice("false", "true"),

    identifier: _ => /[a-zA-Z_][a-zA-Z0-9_]*/,

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*[^*]*\*+([^\/*][^*]*\*+)*\//)),
  },
});
