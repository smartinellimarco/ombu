// The assembler of the PIO of Raspberry Pi's RP2040 and RP2350, as its own lexer.ll and parser.yy.
// https://github.com/raspberrypi/pico-sdk/tree/master/tools/pioasm
const EOL = /\r?\n/;

const anyCase = word => alias(new RegExp([...word].map(c => (/[a-z]/.test(c) ? `[${c}${c.toUpperCase()}]` : c)).join("")), word);

const words = (...all) => choice(...all.map(anyCase));

module.exports = grammar({
  name: "pioasm",

  extras: $ => [/[ \t\f\uFEFF]/, $.comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => seq(optional($._line), repeat(seq(EOL, optional($._line))), repeat($.program)),

    // A program goes on up to the next one.
    program: $ =>
      prec.right(seq(alias(/\.program/i, $.directive_name), field("name", $.identifier), repeat(seq(EOL, optional($._line))))),

    _line: $ => choice($.code_block, $.define, $.language_option, $.directive, $.label, seq(optional($.label), $.instruction)),

    label: $ => seq($._symbol, ":"),

    _symbol: $ => seq(optional(choice(anyCase("public"), "*")), field("name", $.identifier)),

    // Directives

    // `.define public DELAY 3`
    define: $ => seq(alias(/\.define/i, $.directive_name), $._symbol, field("value", $._expression)),

    // `.lang_opt python out_init = pico.PIO.OUT_HIGH`
    language_option: $ =>
      seq(
        alias(/\.lang_opt/i, $.directive_name),
        field("language", $.language),
        field("name", $.option_name),
        "=",
        field("value", choice($.string, $.number, $.raw_value)),
      ),

    string: _ => /"[^"\n]*"/,

    directive: $ => seq($.directive_name, repeat(choice($._value, $.option, $.float, "<", ","))),

    directive_name: _ => token(prec(-1, /\.[A-Za-z_]\w*/)),

    option: _ =>
      words(
        "opt", "optional", "pindirs", "left", "right", "auto", "manual", "txrx", "tx", "rx", "txput", "txget",
        "putget", "rxfifo", "txfifo", "irq", "next", "prev", "set", "rp2040", "rp2350",
      ),

    // Instructions

    // `out pins, 1 side 0 [2]`
    instruction: $ =>
      seq(field("opcode", $.opcode), repeat(choice($._operand, ",")), repeat(choice($.side_set, $.delay))),

    opcode: _ => words("nop", "jmp", "wait", "in", "out", "push", "pull", "mov", "irq", "set"),

    _operand: $ => choice($._expression, $.register, $.fifo, $.inverted, $.offset, $.decrement, $.comparison, $.modifier),

    register: _ =>
      words(
        "pins", "null", "pindirs", "x", "y", "pc", "exec", "isr", "osr", "osre", "status", "pin", "gpio", "irq",
        "jmppin",
      ),

    // `rxfifo[y]`
    fifo: $ => seq(alias(anyCase("rxfifo"), $.register), "[", choice($._expression, $.register), "]"),

    // `jmppin + 3`
    offset: $ => seq($.register, "+", $._value),

    inverted: $ => seq(choice("!", "~", "::"), $.register),

    decrement: $ => seq($.register, "--"),

    comparison: $ => seq($.register, "!=", $.register),

    modifier: _ =>
      words("block", "noblock", "iffull", "ifempty", "rel", "clear", "wait", "nowait", "set", "next", "prev"),

    side_set: $ => seq(words("side", "sideset", "side_set"), field("value", $._value)),

    delay: $ => seq("[", $._expression, "]"),

    // Expressions

    _value: $ => choice($.number, $.identifier, $.parenthesized_expression),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    _expression: $ => choice($._value, $.unary_expression, $.binary_expression),

    unary_expression: $ => prec(6, seq(field("operator", choice("-", "::")), $._expression)),

    binary_expression: $ =>
      choice(
        ...[
          [1, ["|", "&", "^"]],
          [2, ["<<", ">>"]],
          [3, ["+", "-"]],
          [4, ["*", "/"]],
        ].map(([level, operators]) =>
          prec.left(
            level,
            seq(field("left", $._expression), field("operator", choice(...operators)), field("right", $._expression)),
          ),
        ),
      ),

    number: _ => choice(/0[xX][0-9a-fA-F]+/, /0[bB][01]+/, /\d+/, words("one", "zero")),

    float: _ => /\d+\.\d*|\.\d+/,

    identifier: _ => /[A-Za-z_]\w*/,

    // They go after the numbers: of two tokens as long the first is the one.
    language: _ => /[^\s"=]+/,

    option_name: _ => /[^\s"=]+/,

    raw_value: _ => /[^\s"=]+/,

    // % c-sdk { ... %}
    code_block: $ => seq("%", field("language", $.language), "{", optional(field("body", $.code)), "%}"),

    code: _ => /([^%]|%+[^%}])+/,

    comment: _ => token(choice(/;[^\n]*/, /\/\/[^\n]*/, /\/\*([^*]|\*+[^*\/])*\*+\//)),
  },
});
