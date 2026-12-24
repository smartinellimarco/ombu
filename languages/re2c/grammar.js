// re2c, of the syntax its own lexer reads: https://re2c.org/manual/manual_c.html
//
// A file is of another language, with blocks in it: `/*!re2c ... */`, or `%{ ... %}`. With `-F` a name can be
// defined and used as Flex does, `DIGIT [0-9]` and `{DIGIT}`.
const NAME = /[A-Za-z_]\w*/;

const PREC = { lookahead: 1, alternation: 2, difference: 3, concatenation: 4, repetition: 5 };

// `/*!local:re2c` and `%{local`
const open = kinds => [new RegExp(`/\\*!(${kinds}):re2c`), new RegExp(`%\\{(${kinds})`)];

module.exports = grammar({
  name: "re2c",

  extras: $ => [/\s/, $.comment, $.line_directive],

  conflicts: $ => [[$.reference, $.definition]],

  rules: {
    document: $ =>
      seq(optional($.command), repeat(choice($.host, $.block, $.special_block, $.include_block, $.ignore_block))),

    // `// re2rust $INPUT -o $OUTPUT`, how it is run, and with that what it's written in
    command: $ =>
      seq(
        token(prec(3, /(\/\/|#|--|\(\*)([ \t]*|go:generate )re2/)),
        choice(
          token.immediate("c"),
          alias(token.immediate(/d|go|hs|java|js|ocaml|py|rust|swift|v|zig/), $.language),
        ),
        token.immediate(/[^\w\n][^\n]*/),
      ),

    // What is around of the blocks

    host: $ => prec.right(repeat1(choice($._host_text, $._host_sign))),

    _host_text: _ => token(prec(1, /([^\/%]|\/+[^\/*]|\/\*[^!]|%+[^%{])+/)),

    _host_sign: _ => token(prec(-1, /\/\*!|%\{|\/+|%+/)),

    // Blocks

    block: $ =>
      seq(
        alias(token(prec(2, choice("/*!re2c", /%\{\r?\n/, ...open("local|rules|use")))), $.block_start),
        optional($._block_name),
        repeat($._statement),
        $.block_end,
      ),

    // `/*!max:re2c*/` and `/*!stags:re2c:a:b format = "int @@;"; */`
    special_block: $ =>
      seq(
        alias(
          token(
            prec(
              2,
              choice(
                ...open("conditions|getstate|max|maxnmatch|mtags|mvars|stags|svars|types"),
                /\/\*!header:re2c:(on|off)/,
                /%\{header:(on|off)/,
              ),
            ),
          ),
          $.block_start,
        ),
        repeat($._block_name),
        repeat($.block_option),
        $.block_end,
      ),

    include_block: $ =>
      seq(alias(token(prec(2, choice(...open("include")))), $.block_start), alias($.string, $.path), $.block_end),

    ignore_block: _ => token(prec(2, choice(/\/\*!ignore:re2c([^*]|\*+[^*\/])*\*+\//, /%\{ignore([^%]|%+[^%}])*%+\}/))),

    block_end: _ => choice("*/", "%}"),

    _block_name: $ => seq(token.immediate(":"), alias(token.immediate(NAME), $.block_name)),

    block_option: $ => seq(field("name", choice("format", "separator")), "=", $.string, ";"),

    // Statements

    _statement: $ => choice($.definition, $.configuration, $.rule, $.use, $.include),

    definition: $ =>
      choice(
        seq(field("name", $.name), "=", field("value", $._pattern), ";"),
        prec.dynamic(1, seq(field("name", $.name), field("value", $._pattern), $._newline)),
      ),

    _newline: _ => token(prec(1, /\r?\n/)),

    // `re2c:define:YYCTYPE = "unsigned char";`
    configuration: $ =>
      seq("re2c:", $.option, "=", optional(field("value", $._value)), ";"),

    _value: $ => choice(repeat1($.string), $.number, $.list, alias($._naked, $.value)),

    list: $ => seq("[", optional(seq($.string, repeat(seq(",", $.string)))), "]"),

    option: _ => token.immediate(/[\w:@-]+/),

    number: _ => token(prec(1, /-?\d+/)),

    _naked: _ => /[^\s;'"\[][^\s;]*/,

    use: $ => seq("!use", token.immediate(":"), alias(token.immediate(NAME), $.block_name), ";"),

    include: $ => seq("!include", alias($.string, $.path), ";"),

    // `<a, b> "x" => c { ... }`
    rule: $ =>
      choice(
        seq(optional($.conditions), field("pattern", choice($._pattern, $.default)), $._end),
        seq($.conditions, $._end),
        seq(choice("!entry", "!pre_rule", "!post_rule"), $.action),
      ),

    default: _ => "*",

    _end: $ => prec.right(choice($.action, seq($.transition, optional($.action)))),

    conditions: $ =>
      seq("<", optional("!"), optional(choice("*", seq($.condition, repeat(seq(",", $.condition))))), ">"),

    condition: _ => NAME,

    transition: $ => seq(choice("=>", ":=>"), $.condition),

    // Patterns

    _pattern: $ =>
      choice($.lookahead, $.alternation, $.difference, $.concatenation, $.repetition, $._atom),

    lookahead: $ => prec.left(PREC.lookahead, seq($._pattern, "/", $._pattern)),

    alternation: $ => prec.left(PREC.alternation, seq($._pattern, "|", $._pattern)),

    difference: $ => prec.left(PREC.difference, seq($._pattern, "\\", $._pattern)),

    concatenation: $ => prec.left(PREC.concatenation, seq($._pattern, $._pattern)),

    repetition: $ => prec(PREC.repetition, seq($._pattern, choice("*", "+", "?", $.count))),

    count: _ => token(prec(1, /\{\d+(,\d*)?\}/)),

    _atom: $ =>
      choice(
        $.string,
        $.character_class,
        $.reference,
        $.tag,
        alias(".", $.any),
        alias("$", $.end_of_input),
        $.group,
        alias($._digit, $.literal),
      ),

    group: $ => seq(choice("(", "(!"), optional($._pattern), ")"),

    reference: $ => choice($.name, $.braced_name),

    // One token, as an action starts with a `{` too
    braced_name: _ => token(/\{[A-Za-z_]\w*\}/),

    name: _ => NAME,

    _digit: _ => /\d/,

    tag: _ => token(/[@#][A-Za-z_]\w*/),

    string: $ =>
      choice(
        seq('"', repeat(choice($.escape_sequence, token.immediate(prec(2, /[^"\\\n]+/)))), token.immediate('"')),
        seq("'", repeat(choice($.escape_sequence, token.immediate(prec(2, /[^'\\\n]+/)))), token.immediate("'")),
      ),

    character_class: $ =>
      seq(
        "[",
        optional(token.immediate(prec(3, "^"))),
        repeat(choice($.escape_sequence, token.immediate(prec(2, /[^\]\\\n]+/)))),
        token.immediate("]"),
      ),

    escape_sequence: _ => token.immediate(prec(2, /\\(x[0-9a-fA-F]{2}|[uX][0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[0-3][0-7]{2}|[^\n])/)),

    // Actions, of the language of the file

    action: $ =>
      choice(seq("{", optional(alias($._code, $.host)), "}"), seq(":=", alias($._indented_code, $.host))),

    _code: $ => repeat1(choice($._code_text, $._code_string, seq("{", optional($._code), "}"))),

    _code_text: _ => token(prec(-1, /[^{}"'`\/\s]+|["'`\/]/)),

    _code_string: _ => token(/"([^"\\]|\\(.|\n))*"|'([^'\\\n]|\\[^\n]|\\[uxo]\{\w+\})+'|`[^`]*`/),

    // It goes on in every line with a blank before it.
    _indented_code: _ => token.immediate(prec(1, /[^\n]*(\n+[ \t\r]+[^\n]*)*/)),

    line_directive: _ => token(prec(1, /#[ \t]*line[ \t]+\d+([ \t]+"[^"\n]*")?/)),

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*([^*]|\*+[^*\/])*\*+\//)),
  },
});
