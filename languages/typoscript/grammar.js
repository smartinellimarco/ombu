// TypoScript goes line by line, as TYPO3's own LosslessTokenizer reads it. What is after a statement that
// is already whole is a comment, with or without a `#`.
// https://docs.typo3.org/m/typo3/reference-typoscript/main/en-us/Syntax/
const EOL = /\r?\n/;

const PART = "([^\\s=<>{(.:\\\\]|\\\\[^\\n]|:[^\\s=<>{(.\\\\])";

const list = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

const string = ($, quote) =>
  seq(
    quote,
    repeat(
      choice(
        $.constant,
        alias(token.immediate(prec(1, /\\[^\n]/)), $.escape_sequence),
        token.immediate(prec(1, new RegExp(`[^\\n\\\\{${quote}]+|\\{`))),
      ),
    ),
    token.immediate(quote),
  );

const keyword = word => alias(new RegExp([...word].map(c => `[${c}${c.toUpperCase()}]`).join("")), word);

module.exports = grammar({
  name: "typoscript",

  extras: $ => [/[ \t\f\uFEFF]/],

  rules: {
    source_file: $ => seq(optional($._line), repeat(choice($._body, $.conditional, $._end))),

    // [page["uid"] == 1] ... [else] ... [end]
    conditional: $ =>
      prec.right(
        seq(
          $.condition,
          optional($._rest),
          optional($._body),
          optional($.else_clause),
          optional($._end),
        ),
      ),

    else_clause: $ => prec.right(seq("[", keyword("else"), "]", optional($._rest), optional($._body))),

    _end: $ => seq("[", choice(keyword("end"), keyword("global")), "]", optional($._rest)),

    _body: $ => prec.right(repeat1(seq(EOL, optional($._line)))),

    _line: $ =>
      choice(
        $.assignment,
        $.multiline_assignment,
        $.modification,
        $.reference,
        $.copy,
        $.unset,
        $.block_statement,
        $.import,
        $.include,
        $.comment,
      ),

    path: $ => seq(optional("."), $.identifier, repeat(seq(token.immediate("."), alias($._part, $.identifier)))),

    identifier: _ => new RegExp(`([^\\s=<>{}(.:\\\\#\\[@/]|\\\\[^\\n]|/[^\\s/*=<>{(.:])${PART}*`),

    _part: _ => token.immediate(new RegExp(`${PART}+`)),

    // `page.10.value = Hello {$name}`
    assignment: $ => seq(field("name", $.path), "=", optional(field("value", $.value))),

    value: $ => repeat1(choice($.constant, $.text)),

    text: _ => /[^\s{]([^\n{]*[^\s{])?|\{/,

    // `{$page.title ?? $title}`
    constant: $ =>
      seq("{$", $._constant_path, repeat(seq("??", "$", $._constant_path)), "}"),

    _constant_path: $ => alias(/[^\s{}?$]+/, $.identifier),

    // page.10.value (
    //   Hello
    // )
    multiline_assignment: $ =>
      seq(
        field("name", $.path),
        choice(
          seq("(", field("value", alias($._multiline_value, $.value)), ")", optional($._rest)),
          field("value", alias(token(prec(2, /\([^\n]*\)/)), $.text)),
        ),
      ),

    _multiline_value: $ => choice($._text_line, seq(optional($._text_line), repeat1(seq(EOL, optional($._text_line))))),

    // Only the first `)` of a line closes.
    _text_line: $ =>
      seq(choice($.constant, alias($._first_text, $.text)), repeat(choice($.constant, alias($._more_text, $.text)))),

    _first_text: _ => /[^\s{)][^\r\n{]*|\{/,

    _more_text: _ => token.immediate(/[^\r\n{]+|\{/),

    // `page.10.value := addToList(1,2)`
    modification: $ =>
      seq(field("name", $.path), ":=", field("function", $.function_name), field("arguments", $.arguments), optional($._rest)),

    function_name: _ => /[^\s(]+/,

    arguments: $ => seq("(", repeat(choice($.constant, $._argument, $._nested, ",")), ")"),

    _argument: $ => alias(token(prec(-1, /[^\s{(),]([^\n{(),]*[^\s{(),])?|\{/)), $.text),

    _nested: $ => seq("(", repeat(choice($.constant, $._argument, $._nested, ",")), ")"),

    reference: $ => seq(field("name", $.path), "=<", field("value", $.path), optional($._rest)),

    copy: $ => seq(field("name", $.path), "<", field("value", $.path), optional($._rest)),

    unset: $ => seq(field("name", $.path), ">", optional($._rest)),

    block_statement: $ => seq(field("name", $.path), field("body", $.block)),

    block: $ => seq("{", optional($._rest), optional($._body), "}", optional($._rest)),

    import: $ => seq("@import", field("path", $.string), optional($._rest)),

    // Of before TYPO3 12
    include: $ =>
      seq("<INCLUDE_TYPOSCRIPT:", repeat(seq(alias(/[a-zA-Z]+/, $.attribute), "=", $.string)), ">", optional($._rest)),

    _rest: $ => choice($.comment, alias(token(prec(-2, /[^\s][^\n]*/)), $.comment)),

    comment: _ => token(prec(3, choice(/#[^\n]*/, /\/\/[^\n]*/, /\/\*([^*]|\*+[^*\/])*\*+\//))),

    // The conditions are of Symfony's ExpressionLanguage.
    // https://symfony.com/doc/current/reference/formats/expression_language.html
    condition: $ => seq("[", $._expression, "]"),

    _expression: $ =>
      choice(
        $.name,
        $.string,
        $.number,
        $.boolean,
        $.null,
        $.constant,
        $.array,
        $.object,
        $.parenthesized_expression,
        $.call,
        $.member_expression,
        $.subscript_expression,
        $.unary_expression,
        $.binary_expression,
        $.ternary_expression,
      ),

    name: _ => /[A-Za-z_]\w*/,

    string: $ => choice(string($, '"'), string($, "'")),

    number: _ => /\d[\d_]*(\.\d[\d_]*)?([eE][+-]?\d+)?|\.\d[\d_]*/,

    boolean: _ => choice("true", "false", "TRUE", "FALSE"),

    null: _ => choice("null", "NULL"),

    array: $ => seq("[", list($._expression), "]"),

    object: $ => seq("{", list($.pair), "}"),

    pair: $ => seq(field("key", choice($.name, $.string, $.number, $.parenthesized_expression)), ":", field("value", $._expression)),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    call: $ =>
      prec(20, seq(field("function", choice($.name, $.member_expression)), field("arguments", alias($._call_arguments, $.arguments)))),

    _call_arguments: $ => seq("(", list($._expression), ")"),

    member_expression: $ =>
      prec(20, seq(field("object", $._expression), choice(".", "?."), field("property", $.name))),

    subscript_expression: $ => prec(20, seq(field("object", $._expression), "[", field("index", $._expression), "]")),

    unary_expression: $ =>
      choice(
        prec(8, seq(field("operator", choice("not", "!")), $._expression)),
        prec(19, seq(field("operator", choice("-", "+", "~")), $._expression)),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [1, ["??"]],
          [2, ["or", "||"]],
          [3, ["xor"]],
          [4, ["and", "&&"]],
          [5, ["|"]],
          [6, ["^"]],
          [7, ["&"]],
          [9, ["==", "===", "!=", "!==", "<", ">", ">=", "<=", "not in", "in", "contains", "starts with", "ends with", "matches"]],
          [10, ["..", "<<", ">>"]],
          [11, ["+", "-"]],
          [12, ["~"]],
          [13, ["*", "/", "%"]],
          [14, ["**"]],
        ].map(([level, operators]) =>
          prec.left(
            level,
            seq(field("left", $._expression), field("operator", choice(...operators)), field("right", $._expression)),
          ),
        ),
      ),

    ternary_expression: $ =>
      prec.right(
        seq(
          field("condition", $._expression),
          choice(
            seq("?", field("consequence", $._expression), optional(seq(":", field("alternative", $._expression)))),
            seq("?:", field("alternative", $._expression)),
          ),
        ),
      ),
  },
});
