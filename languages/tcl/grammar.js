// https://www.tcl-lang.org/man/tcl9.0/TclCmd/Tcl.html
// https://www.tcl-lang.org/man/tcl9.0/TclCmd/expr.html

const PREC = {
  ternary: 1,
  or: 2,
  and: 3,
  bit_or: 4,
  bit_xor: 5,
  bit_and: 6,
  contain: 7,
  equal: 8,
  compare: 9,
  shift: 10,
  add: 11,
  multiply: 12,
  power: 13,
  unary: 14,
};

// What is in braces after one of these is never a script.
const TAKES_TEXT = [
  "append",
  "array",
  "binary",
  "clock",
  "concat",
  "critcl::argtype",
  "critcl::ccode",
  "critcl::ccommand",
  "critcl::cinit",
  "critcl::code",
  "critcl::cproc",
  "critcl::resulttype",
  "error",
  "exec",
  "file",
  "format",
  "glob",
  "incr",
  "info",
  "join",
  "lappend",
  "lassign",
  "lindex",
  "linsert",
  "list",
  "llength",
  "lrange",
  "lreplace",
  "lsearch",
  "lset",
  "lsort",
  "package",
  "puts",
  "return",
  "scan",
  "split",
  "string",
  "subst",
  "throw",
  "unset",
  "variable",
];

const next_to = (text) => token.immediate(prec(1, text));

const substituted = ($) =>
  choice(
    $.array_index,
    seq(
      choice(alias($._substituted_id, $.id), seq(alias($._variable_open, "{"), alias(/[^}]+/, $.id), "}")),
      optional($.array_index),
    ),
  );

module.exports = grammar({
  name: "tcl",

  externals: $ => [
    $.comment,
    $.unpack,
    $._script_open,
    $._script_close,
    $._list_open,
    $._text_open,
    $._expr_open,
    $._variable_open,
    $._word_open,
    $._word_close,
    $._word_bracket,
    $._lone_bracket,
    "\n",
    "]",
    $._recovering,
  ],

  extras: _ => [/\s/, /\\\r?\n/],

  // foreach name $list break
  conflicts: $ => [[$.arguments, $.foreach]],

  rules: {
    source_file: $ => optional($._script),

    _script: $ =>
      choice(
        repeat1($._terminator),
        seq(
          repeat($._terminator),
          $._command,
          repeat(seq(repeat1($._terminator), $._command)),
          repeat($._terminator),
        ),
      ),

    _terminator: _ => choice("\n", ";"),

    // Commands
    _command: $ =>
      choice(
        $.catch,
        $.command,
        $.comment,
        $.expr_cmd,
        $.for,
        $.foreach,
        $.global,
        $.if,
        $.namespace,
        $.procedure,
        $.regexp,
        $.regsub,
        $.set,
        $.switch,
        $.try,
        $.while,
      ),

    command: $ =>
      choice(
        seq(
          field("name", alias(choice(...TAKES_TEXT), $.simple_word)),
          optional(field("arguments", alias($._texts, $.word_list))),
        ),
        seq(field("name", $._word), optional(field("arguments", $.word_list))),
      ),

    word_list: $ => repeat1($._word),

    _texts: $ => repeat1($._text),

    namespace: $ => seq("namespace", $.word_list),

    global: $ => seq("global", repeat($._text)),

    set: $ => seq("set", field("name", $._variable_name), repeat(field("value", $._text))),

    _variable_name: $ =>
      choice(
        $.braced_word_simple,
        seq(
          choice($.id, $.simple_word, $.quoted_word, $.variable_substitution, $.command_substitution, $.escaped_character),
          repeat(choice($.array_index, $._piece)),
        ),
      ),

    regexp: $ => seq("regexp", repeat1($._text)),

    regsub: $ => seq("regsub", repeat1($._text)),

    // proc Circle {this x} Shape {$x} { … }, of stooop
    procedure: $ =>
      seq(
        "proc",
        field("name", $._text),
        field("arguments", choice($.arguments, $._substitution)),
        repeat(seq($._bare_word, $._text)),
        field("body", $._body),
      ),

    arguments: $ => choice(seq(alias($._list_open, "{"), repeat($.argument), "}"), $.simple_word),

    argument: $ =>
      choice(
        field("name", $._argument_name),
        seq("{", field("name", $._argument_name), optional(field("default", $._default)), "}"),
      ),

    _argument_name: $ => choice($.quoted_word, alias($._list_word, $.simple_word)),

    _default: $ =>
      choice($.quoted_word, alias($._nested_text, $.braced_word_simple), alias($._list_word, $.simple_word)),

    // Flow
    if: $ =>
      seq(
        "if",
        field("condition", $.expr),
        optional("then"),
        field("consequence", $._body),
        repeat(field("alternative", $.elseif)),
        optional(field("alternative", choice($.else, $.braced_word))),
      ),

    elseif: $ =>
      seq("elseif", field("condition", $.expr), optional("then"), field("consequence", $._body)),

    else: $ => seq("else", field("consequence", $._body)),

    while: $ => seq("while", field("condition", $.expr), field("body", $._body)),

    for: $ =>
      seq(
        "for",
        field("start", $._body),
        field("condition", $.expr),
        field("next", $._body),
        field("body", $._body),
      ),

    foreach: $ =>
      seq(
        choice("foreach", "lmap"),
        choice($.arguments, $._substitution),
        $._text,
        repeat(seq($.arguments, $._text)),
        field("body", choice($.braced_word, $.simple_word, $._substitution)),
      ),

    switch: $ =>
      seq(
        "switch",
        repeat(choice(alias($._option, $.simple_word), seq(alias($._option_of_name, $.simple_word), $._text))),
        field("value", $._text),
        choice(
          seq(alias($._list_open, "{"), repeat(choice($.comment, $.switch_arm)), "}"),
          repeat1(alias($._inline_arm, $.switch_arm)),
          $._bare_word,
        ),
      ),

    _option_of_name: _ => token(prec(1, choice("-indexvar", "-matchvar"))),

    _option: _ => token(prec(1, /-[a-z-]+/)),

    // Those of a list have no substitutions.
    switch_arm: $ =>
      seq(
        field("pattern", choice($.quoted_word, $.braced_word_simple, alias($._list_word, $.simple_word))),
        field("body", choice($.braced_word, alias($._list_word, $.simple_word))),
      ),

    _list_word: _ => /([^\s{}"\\]|\\.)([^\s{}\\]|\\.)*/,

    _inline_arm: $ => seq(field("pattern", choice($.braced_word_simple, $.quoted_word, $._bare_word)), field("body", $._body)),

    catch: $ => seq("catch", field("body", $._body), repeat($._text)),

    try: $ =>
      seq(
        "try",
        field("body", $._body),
        repeat(field("handler", $.handler)),
        optional(field("finally", $.finally)),
      ),

    handler: $ =>
      seq(choice("on", "trap"), field("code", $._text), $.arguments, field("body", $._body)),

    finally: $ => seq("finally", field("body", $._body)),

    _body: $ => choice($.braced_word, $._bare_word, $.quoted_word),

    // Expressions
    expr_cmd: $ => seq("expr", alias($._loose_expr, $.expr)),

    _loose_expr: $ => choice($._braced_expr, repeat1($._expr)),

    expr: $ => choice($._braced_expr, $._expr),

    _braced_expr: $ => seq(alias($._expr_open, "{"), $._expr, "}"),

    _expr: $ =>
      choice(
        $.binop_expr,
        $.braced_word_simple,
        $.escaped_character,
        $.function_call,
        $.number,
        $.quoted_word,
        $.ternary_expr,
        $.unary_expr,
        alias($._expr_command, $.command_substitution),
        alias($._expr_variable, $.variable_substitution),
        $._joined,
        alias($._name, $.simple_word),
        seq("(", $._expr, ")"),
      ),

    // The same as the ones of a word, which goes on when something is next to them: $a?$b:$c
    _expr_command: $ => seq("[", optional($._script), "]"),

    _expr_variable: $ => seq("$", substituted($)),

    // $a$b, [a].[b], and the R$i of what is put in an expression later
    _joined: $ =>
      seq(
        choice(
          alias($._expr_command, $.command_substitution),
          alias($._expr_variable, $.variable_substitution),
          alias($._name, $.simple_word),
        ),
        repeat1(
          choice(
            alias($._next_command_substitution, $.command_substitution),
            alias($._next_variable_substitution, $.variable_substitution),
            alias(next_to("."), $.simple_word),
          ),
        ),
      ),

    function_call: $ =>
      prec(
        PREC.unary,
        seq(
          field("name", alias($._name, $.simple_word)),
          "(",
          optional(seq($._expr, repeat(seq(",", $._expr)))),
          ")",
        ),
      ),

    _name: _ => /[A-Za-z_]\w*(::\w+)*/,

    number: _ =>
      token(
        choice(
          /0[xX][0-9a-fA-F_]+/,
          /0[bB][01_]+/,
          /0[oO][0-7_]+/,
          /\d[\d_]*(\.[\d_]*)?([eE][+-]?\d+)?/,
          /\.\d[\d_]*([eE][+-]?\d+)?/,
        ),
      ),

    unary_expr: $ => prec(PREC.unary, seq(choice("-", "+", "~", "!"), $._expr)),

    binop_expr: $ =>
      choice(
        prec.right(PREC.power, seq($._expr, "**", $._expr)),
        ...[
          [PREC.multiply, "*", "/", "%"],
          [PREC.add, "+", "-"],
          [PREC.shift, "<<", ">>"],
          [PREC.compare, "<", ">", "<=", ">=", "lt", "gt", "le", "ge"],
          [PREC.equal, "==", "!=", "eq", "ne"],
          [PREC.contain, "in", "ni"],
          [PREC.bit_and, "&"],
          [PREC.bit_xor, "^"],
          [PREC.bit_or, "|"],
          [PREC.and, "&&"],
          [PREC.or, "||"],
        ].map(([level, ...signs]) => prec.left(level, seq($._expr, choice(...signs), $._expr))),
      ),

    ternary_expr: $ => prec.right(PREC.ternary, seq($._expr, "?", $._expr, ":", $._expr)),

    // Words. What is in braces is a script or a text: the scanner tells when it could be any of them.
    _word: $ => seq(optional($.unpack), choice($.braced_word, $.braced_word_simple, $.quoted_word, $._bare_word)),

    _text: $ => seq(optional($.unpack), choice($.braced_word_simple, $.quoted_word, $._bare_word)),

    braced_word: $ => seq(alias($._script_open, "{"), optional($._script), alias($._script_close, "}")),

    braced_word_simple: $ => seq(alias($._text_open, "{"), optional($._braced_text), "}"),

    _nested_text: $ => seq("{", optional($._braced_text), "}"),

    _braced_text: $ => repeat1(choice($._literal, alias($._nested_text, $.braced_word_simple))),

    _literal: _ => /([^{}\\]|\\[^\r]|\\\r\n)+/,

    _bare_word: $ => seq(choice($.simple_word, $.escaped_character, $._substitution_start), repeat($._piece)),

    // One that isn't a name.
    _substitution: $ => seq($._substitution_start, repeat($._piece)),

    // `]` is a word where no `[` is open
    _substitution_start: $ => choice($.command_substitution, $.variable_substitution, "$", $._lone_bracket),

    _piece: $ =>
      choice(
        alias(next_to(/[^\s\\\[\]{}$;]+/), $.simple_word),
        alias(next_to(/\\[^\r\n]/), $.escaped_character),
        alias($._next_command_substitution, $.command_substitution),
        alias($._next_variable_substitution, $.variable_substitution),
        next_to("$"),
        $._word_open,
        $._word_close,
        $._word_bracket,
      ),

    simple_word: _ => /[^\s\\\[\]{}"$;][^\s\\\[\]{}$;]*/,

    id: _ => token(prec(1, /(\w|::+)+/)),

    escaped_character: _ => /\\[^\r\n]/,

    quoted_word: $ =>
      seq(
        '"',
        repeat(
          choice(
            next_to(/[^$\\\["]+/),
            alias(next_to(/\\(\r\n|[^\r])/), $.escaped_character),
            alias($._next_command_substitution, $.command_substitution),
            alias($._next_variable_substitution, $.variable_substitution),
            next_to("$"),
          ),
        ),
        next_to('"'),
      ),

    command_substitution: $ => seq("[", optional($._script), "]"),

    _next_command_substitution: $ => seq(next_to("["), optional($._script), "]"),

    variable_substitution: $ => prec(1, seq("$", $._substituted)),

    _next_variable_substitution: $ => prec(1, seq(next_to("$"), $._substituted)),

    // In parts, as a lexer that is in the middle of a `::` takes any word that has a `:`.
    _substituted_id: _ => prec.right(repeat1(choice(token.immediate(prec(2, /\w+/)), token.immediate(prec(2, /::+/))))),

    _substituted: $ => prec.right(substituted($)),

    array_index: $ =>
      seq(
        token.immediate(prec(2, "(")),
        repeat(
          choice(
            alias(next_to(/[^$\\\[)]+/), $.simple_word),
            alias(next_to(/\\[^\r\n]/), $.escaped_character),
            alias($._next_command_substitution, $.command_substitution),
            alias($._next_variable_substitution, $.variable_substitution),
            next_to("$"),
          ),
        ),
        next_to(")"),
      ),
  },
});
