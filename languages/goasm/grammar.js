// The assembly of Go, for any processor: https://go.dev/doc/asm
//
// A line is what matters, and what an instruction has after its name depends on the processor, so an
// operand is a row of tokens where only the brackets have an order.
const SYMBOL = /[\p{L}_·∕][\p{L}\p{Nd}_·∕]*/;

// The `\` of a line that goes on in the next one can have a comment after it
const GOES_ON = String.raw`\\[ \t\r]*(//[^\n]*|/\*([^*\n]|\*+[^*/\n])*\*+/[ \t\r]*)?\n`;

module.exports = grammar({
  name: "goasm",

  // A function ends where the text of the last of its lines does, which only what comes later tells
  externals: $ => [$._function_end],

  extras: $ => [/[ \t\r\f]/, $.comment, $.block_comment],

  word: $ => $.symbol,

  rules: {
    source_file: $ => seq(optional($._item), repeat(seq($._end, optional($._item)))),

    // In what a macro stands for, a line ends as any other does
    _end: $ => choice("\n", ";", $._goes_on),

    _goes_on: _ => new RegExp(GOES_ON),

    _item: $ => choice($.function, $._line),

    // `TEXT runtime·exit(SB), NOSPLIT, $0-4` and what comes below
    function: $ =>
      seq(
        "TEXT",
        field("name", $.operand),
        repeat(seq(",", optional($.operand))),
        optional(seq($._end, field("body", $.body))),
        $._function_end,
      ),

    body: $ =>
      choice(seq($._line, repeat(seq($._end, optional($._line)))), repeat1(seq($._end, optional($._line)))),

    _line: $ => choice(repeat1($.label), seq(repeat($.label), $._statement)),

    _statement: $ =>
      choice(
        $.data,
        $.instruction,
        $.macro_call,
        $.preproc_def,
        $.preproc_include,
        $.preproc_line,
        alias($._value, $.operand),
      ),

    // What a macro stands for can be only a value: `#define code(n) (n*8)(R3)`
    _value: $ =>
      seq(
        choice($.number, $.string, $.character, $.immediate, $.group, $._sign),
        repeat($._part),
      ),

    label: $ => seq(field("name", $.symbol), token.immediate(prec(1, ":"))),

    // `DATA a<>+0(SB)/8, $1` and `GLOBL a<>(SB), RODATA, $8`
    data: $ => seq(choice("DATA", "GLOBL"), field("name", $.operand), repeat(seq(",", optional($.operand)))),

    instruction: $ => seq(field("name", $.symbol), repeat(prec(1, $.suffix)), optional($._operands)),

    // `ROUND(AX, BX)`
    macro_call: $ => seq(field("name", $.symbol), field("arguments", $.arguments), repeat($._part)),

    arguments: $ => seq(token.immediate("("), optional($._operands), ")"),

    // `.P` in `MOVD.P` and `.B16` in `V0.B16`
    suffix: _ => token.immediate(/\.[\p{L}\p{Nd}_]+/),

    _operands: $ =>
      choice(seq($.operand, repeat(seq(",", optional($.operand)))), repeat1(seq(",", optional($.operand)))),

    operand: $ => repeat1($._part),

    _part: $ =>
      choice(
        $.symbol,
        $.suffix,
        $.linkage,
        $.number,
        $.string,
        $.character,
        $.immediate,
        $.group,
        $._sign,
      ),

    // `$1`, `$runtime·main(SB)` and `$·main`
    immediate: $ => prec.right(seq("$", optional(choice($.symbol, $.number, $.string, $.character, $.group)))),

    // `a<>(SB)` is only of its file, and `a<ABIInternal>(SB)` has the calls of Go
    linkage: $ => choice(token.immediate("<>"), seq(token.immediate("<"), $.symbol, token.immediate(">"))),

    group: $ =>
      choice(seq("(", repeat(choice($._part, ",")), ")"), seq("[", repeat(choice($._part, ",")), "]")),

    _sign: _ => choice("+", "-", "*", "/", "%", "&", "|", "^", "~", "<<", ">>", "->", "@>", "@", "!", "=", "?", ":"),

    symbol: _ => SYMBOL,

    number: _ =>
      token(
        choice(
          /0[xX][0-9a-fA-F_]+/,
          /0[bB][01_]+/,
          /[0-9][0-9_]*/,
          /[0-9]+\.[0-9]*([eE][+-]?[0-9]+)?/,
          /[0-9]+[eE][+-]?[0-9]+/,
          /0[xX][0-9a-fA-F.]+[pP][+-]?[0-9]+/,
        ),
      ),

    string: $ =>
      choice(
        seq('"', repeat(choice($.escape_sequence, token.immediate(prec(1, /[^"\\\n]+/)))), '"'),
        /`[^`]*`/,
      ),

    escape_sequence: _ => token.immediate(/\\([0-7]{3}|x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[^\n])/),

    character: _ => /'(\\([0-7]{3}|x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[^\n])|[^\\\n'])'/,

    comment: _ => token(prec(1, /\/\/[^\n]*/)),

    block_comment: _ => token(prec(1, /\/\*([^*]|\*+[^*/])*\*+\//)),

    // The lines of the preprocessor

    preproc_def: $ =>
      prec.right(
        seq(
          alias(token(prec(2, /#[ \t]*define/)), "#define"),
          field("name", $.symbol),
          optional(field("parameters", $.preproc_params)),
          repeat($._goes_on),
          optional(field("value", $.preproc_arg)),
        ),
      ),

    preproc_params: $ => seq(token.immediate("("), optional(seq($.symbol, repeat(seq(",", $.symbol)))), ")"),

    preproc_arg: _ => token(prec(-1, new RegExp(`[^\\s\\\\]([^\\\\\\n]|${GOES_ON}|\\\\[^\\s/])*`))),

    preproc_include: $ => seq(alias(token(prec(2, /#[ \t]*include/)), "#include"), choice($.string, $.system_path)),

    system_path: _ => /<[^>\n]+>/,

    preproc_line: $ => seq(field("name", $.preproc_name), optional($._operands)),

    preproc_name: _ => token(prec(2, /#[ \t]*(else|endif|ifdef|ifndef|line|undef)/)),
  },
});
