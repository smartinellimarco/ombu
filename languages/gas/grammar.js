// The assembly of GNU `as`, for any processor: https://sourceware.org/binutils/docs/as/Syntax.html
//
// A line is what matters, and what an instruction has after its name depends on the processor, so an
// operand is a row of tokens where only the brackets have an order.
const SYMBOL = /([A-Za-z_.]|\\[A-Za-z_]\w*|\\\(\)|\\@|[^\x00-\x7f])([\w.$?]|\\[A-Za-z_]\w*|\\\(\)|\\@|[^\x00-\x7f])*/;

module.exports = grammar({
  name: "gas",

  externals: $ => [$.comment, $.block_comment, "#", $._line_start, $._string_text],

  extras: $ => [/[ \t\r\f]/, /\\\r?\n/, $.comment, $.block_comment],

  word: $ => $.symbol,

  conflicts: $ => [[$._sign, $.assignment], [$.instruction]],

  rules: {
    source_file: $ => seq(optional($._line), repeat(seq($._end, optional($._line)))),

    _end: _ => choice("\n", ";"),

    _line: $ => choice($._statement, repeat1($.label), seq(repeat1($.label), $._statement)),

    _statement: $ =>
      choice(
        $._line_start,
        $.assignment,
        $.directive,
        $.instruction,
        $.preproc_def,
        $.preproc_include,
        $.preproc_line,
      ),

    label: $ => seq(field("name", choice($.symbol, $._local, $.number, $.string)), token.immediate(prec(1, ":"))),

    assignment: $ =>
      prec.dynamic(1, prec.right(seq(field("name", choice($.symbol, $._local)), choice("=", "=="), field("value", $.operand)))),

    directive: $ => prec.right(seq(field("name", $.directive_name), optional($._operands))),

    directive_name: _ => token(prec(1, /\.[a-z][a-z0-9_]*/)),

    instruction: $ =>
      prec.right(seq(optional($.prefix), field("name", $.symbol), optional($._operands))),

    prefix: _ => choice("addr32", "bnd", "data16", "lock", "notrack", "rep", "repe", "repne", "repnz", "repz"),

    _operands: $ =>
      prec.right(
        choice(
          seq($.operand, repeat(seq(",", optional($.operand)))),
          repeat1(seq(",", optional($.operand))),
        ),
      ),

    operand: $ => prec.right(repeat1($._item)),

    _item: $ =>
      choice(
        $.symbol,
        $.register,
        $.number,
        $.local_reference,
        $.string,
        $.character,
        $.immediate,
        $.modifier,
        $.group,
        $._sign,
      ),

    // `%eax`, `%st(1)`, and what the relocations of some processors are: `%hi(name)`
    register: _ => token(prec(1, /%[A-Za-z_]\w*/)),

    // `$1` and `#1`
    immediate: $ => prec.right(1, seq(choice("$", "#"), optional($._item))),

    // `@function`, `name@PLT` and `:lo12:name`
    modifier: _ => token(choice(/@[A-Za-z_][\w.]*/, /:[a-z][a-z0-9_]*:/)),

    group: $ =>
      choice(
        seq("(", repeat(choice($._item, ",")), ")"),
        seq("[", repeat(choice($._item, ",")), "]"),
        seq("{", repeat(choice($._item, ",")), "}"),
      ),

    _sign: _ =>
      choice(
        "+", "-", "*", "/", "%", "&", "|", "^", "~", "!", "<", ">", "=", ":", "?", "@",
        "<<", ">>", "==", "!=", "<>", "<=", ">=", "&&", "||", "##",
      ),

    symbol: _ => SYMBOL,

    // `$L2:`, the ones a compiler writes for MIPS and Alpha
    _local: $ => alias(/\$[A-Za-z_][\w.$]*/, $.symbol),

    number: _ =>
      token(
        choice(
          /0[xX][0-9a-fA-F_]+/,
          /0[bB][01_]+/,
          /[0-9][0-9_]*/,
          /[0-9][0-9a-fA-F]*[hH]/,
          /[0-9]+\.[0-9]*([eE][+-]?[0-9]+)?/,
          /[0-9]+[eE][+-]?[0-9]+/,
          /0[fFdDrR][+-]?[0-9]+(\.[0-9]*)?([eE][+-]?[0-9]+)?/,
          /[0-9]+([uU][lL]{0,2}|[lL]{1,2}[uU]?)/,
          /0[xX][0-9a-fA-F]+([uU][lL]{0,2}|[lL]{1,2}[uU]?)/,
        ),
      ),

    local_reference: _ => token(prec(1, /[0-9]+[bf]/)),

    string: $ => seq('"', repeat(choice($.escape_sequence, $._string_text)), token.immediate('"')),

    escape_sequence: _ => token.immediate(/\\([0-7]{1,3}|x[0-9a-fA-F]+|.|\r?\n)/),

    character: _ => token(/'(\\([0-7]{1,3}|x[0-9a-fA-F]+|[^\n])|[^\\\n])'?/),

    // The lines of the preprocessor of C

    preproc_def: $ =>
      prec.right(
        seq(
          alias(token(prec(2, /#[ \t]*define/)), "#define"),
          field("name", $.symbol),
          optional(field("parameters", $.preproc_params)),
          optional(field("value", $.preproc_arg)),
        ),
      ),

    preproc_params: $ =>
      seq(token.immediate("("), optional(seq($._parameter, repeat(seq(",", $._parameter)))), ")"),

    _parameter: $ => choice($.symbol, "..."),

    preproc_arg: _ => token(prec(-1, /\S([^\\\n]|\\\r?\n|\\[^\r\n])*/)),

    preproc_include: $ =>
      seq(alias(token(prec(2, /#[ \t]*include/)), "#include"), choice($.string, $.system_path, $.symbol)),

    system_path: _ => /<[^>\n]+>/,

    preproc_line: $ => prec.right(seq(field("name", $.preproc_name), optional($._operands))),

    preproc_name: _ =>
      token(prec(2, /#[ \t]*(elif|else|endif|error|if|ifdef|ifndef|line|pragma|undef|warning)/)),
  },
});
