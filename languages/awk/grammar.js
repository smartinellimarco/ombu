// https://pubs.opengroup.org/onlinepubs/9799919799/utilities/awk.html#tag_20_06_13_16
// https://www.gnu.org/software/gawk/manual/gawk.html
// The names of the nodes are those of tree-sitter-awk.

const PREC = {
  ternary: 1,
  or: 2,
  and: 3,
  in: 4,
  match: 5,
  relation: 6,
  concat: 7,
  plus: 8,
  times: 9,
  unary: 10,
  power: 11,
  update: 12,
  call: 13,
};

const BUILTINS = [
  "and", "asort", "asorti", "bindtextdomain", "compl", "cos", "dcgettext", "dcngettext", "exp", "gensub", "gsub",
  "index", "int", "isarray", "log", "lshift", "match", "mktime", "or", "patsplit", "rand", "rshift", "sin", "split",
  "sprintf", "sqrt", "srand", "strftime", "strtonum", "sub", "substr", "systime", "tolower", "toupper", "typeof",
  "xor",
];

const ARITHMETIC = [
  [prec.left, PREC.plus, choice("+", "-")],
  [prec.left, PREC.times, choice("*", "/", "%")],
  [prec.right, PREC.power, choice("^", "**")],
];

const LOGIC = [
  [prec.left, PREC.or, "||"],
  [prec.left, PREC.and, "&&"],
];

const MATCH = [prec.left, PREC.match, choice("~", "!~")];
const COMPARE = [prec.left, PREC.relation, choice("<", "<=", "==", "!=", ">=")];
const GREATER = [prec.left, PREC.relation, ">"];

const list = ($, rule) => seq(rule, repeat(seq(",", repeat($._newline), rule)));

const binary = (left, right) => ([associate, precedence, operator]) =>
  associate(precedence, seq(field("left", left), field("operator", operator), field("right", right)));

// The rules of an expression, which are twice: in a `print` a `>` and a `|` say where it goes
const expressions = (name, operators, ...others) => {
  const inner = $ => $[`_${name}`];

  return {
    [`_${name}`]: $ =>
      choice(
        $._value,
        $.regex,
        alias($[`_${name}_assignment`], $.assignment_exp),
        alias($[`_${name}_binary`], $.binary_exp),
        alias($[`_${name}_concat`], $.string_concat),
        alias($[`_${name}_ternary`], $.ternary_exp),
        alias($[`_${name}_unary`], $.unary_exp),
        ...others.map(rule => $[rule]),
      ),

    [`_${name}_assignment`]: $ =>
      prec.right(
        seq(
          field("left", $._reference),
          choice("=", "+=", "-=", "*=", "/=", "%=", "^=", "**="),
          repeat($._newline),
          field("right", inner($)),
        ),
      ),

    [`_${name}_ternary`]: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", inner($)),
          "?",
          repeat($._newline),
          field("consequence", inner($)),
          ":",
          repeat($._newline),
          field("alternative", inner($)),
        ),
      ),

    [`_${name}_binary`]: $ =>
      choice(
        ...[...ARITHMETIC, ...operators].map(binary(inner($), inner($))),
        ...LOGIC.map(([associate, precedence, operator]) =>
          binary(inner($), seq(repeat($._newline), inner($)))([associate, precedence, operator]),
        ),
        prec.left(
          PREC.in,
          seq(
            field("left", choice(inner($), seq("(", $.exp_list, ")"))),
            field("operator", "in"),
            field("right", choice($._name, $.array_ref)),
          ),
        ),
      ),

    [`_${name}_unary`]: $ =>
      prec(PREC.unary, seq(field("operator", choice("!", "+", "-")), field("argument", inner($)))),

    [`_${name}_concat`]: $ =>
      prec.left(PREC.concat, seq(field("left", inner($)), field("right", $[`_${name}_joined`]))),

    // What can be right after another value starts with no sign: `a -1` is a subtraction
    [`_${name}_joined`]: $ => choice($._value, alias($[`_${name}_joined_binary`], $.binary_exp)),

    [`_${name}_joined_binary`]: $ => choice(...ARITHMETIC.map(binary($[`_${name}_joined`], inner($)))),
  };
};

module.exports = grammar({
  name: "awk",

  extras: $ => [/[ \t\r\f]/, /\\\r?\n/, $.comment],

  // Whether there is an `else` is after the lines and the `;` that could end the `if`
  conflicts: $ => [[$.if_statement]],

  word: $ => $.identifier,

  reserved: {
    global: _ => [
      "BEGIN", "END", "break", "continue", "delete", "do", "else", "exit", "for", "function", "getline", "if", "in",
      "next", "print", "printf", "return", "while",
    ],
  },

  rules: {
    program: $ => repeat(choice($._newline, ";", $.directive, $.func_def, $.rule)),

    _newline: _ => /\n/,

    comment: _ => token(prec(-1, /#[^\r\n]*/)),

    directive: $ => seq(choice("@include", "@load", "@namespace"), $.string),

    rule: $ => prec.right(choice(seq($.pattern, optional($.block)), $.block)),

    pattern: $ => choice("BEGIN", "BEGINFILE", "END", "ENDFILE", $._exp, $.range_pattern),

    range_pattern: $ => seq(field("start", $._exp), ",", repeat($._newline), field("stop", $._exp)),

    func_def: $ =>
      seq(choice("func", "function"), field("name", $._name), "(", optional($.param_list), ")", repeat($._newline), $.block),

    param_list: $ => list($, $.identifier),

    // Statements

    block: $ => seq("{", repeat(choice($._newline, ";", $._statement)), "}"),

    _statement: $ =>
      choice(
        $.block,
        $._exp,
        $.break_statement,
        $.continue_statement,
        $.delete_statement,
        $.do_while_statement,
        $.exit_statement,
        $.for_in_statement,
        $.for_statement,
        $.if_statement,
        $.next_statement,
        $.nextfile_statement,
        $.piped_io_statement,
        $.print_statement,
        $.printf_statement,
        $.redirected_io_statement,
        $.return_statement,
        $.switch_statement,
        $.while_statement,
      ),

    // What an `if` or a loop does
    _body: $ => prec.right(seq(repeat($._newline), field("body", choice($._statement, ";")))),

    _condition: $ => field("condition", seq("(", $._exp, ")")),

    if_statement: $ =>
      prec.dynamic(1, seq("if", $._condition, $._body, optional(seq(repeat(choice($._newline, ";")), $.else_clause)))),

    else_clause: $ => seq("else", $._body),

    while_statement: $ => seq("while", $._condition, $._body),

    do_while_statement: $ => seq("do", $._body, repeat(choice($._newline, ";")), "while", $._condition),

    for_statement: $ =>
      seq(
        "for",
        "(",
        field("initializer", optional($._exp)),
        ";",
        repeat($._newline),
        field("condition", optional($._exp)),
        ";",
        repeat($._newline),
        field("advancement", optional($._exp)),
        ")",
        $._body,
      ),

    for_in_statement: $ =>
      prec(PREC.call, seq("for", "(", field("left", $._name), "in", field("right", choice($._name, $.array_ref)), ")", $._body)),

    switch_statement: $ => seq("switch", "(", $._exp, ")", repeat($._newline), $.switch_body),

    switch_body: $ => seq("{", repeat($._newline), repeat(choice($.switch_case, $.switch_default)), "}"),

    switch_case: $ =>
      seq(
        "case",
        field("value", choice($.number, seq(choice("+", "-"), $.number), $.regex, $.regex_constant, $.string)),
        $._case_body,
      ),

    switch_default: $ => seq("default", $._case_body),

    _case_body: $ => seq(":", repeat(choice($._newline, ";", $._statement))),

    break_statement: _ => "break",
    continue_statement: _ => "continue",
    next_statement: _ => "next",
    nextfile_statement: _ => "nextfile",

    delete_statement: $ => seq("delete", choice($._name, $.array_ref, seq("(", choice($._name, $.array_ref), ")"))),

    exit_statement: $ => prec.right(seq("exit", optional($._exp))),
    return_statement: $ => prec.right(seq("return", optional($._exp))),

    // Output

    print_statement: $ => prec.right(seq("print", optional($._output))),
    printf_statement: $ => prec.right(seq("printf", $._output)),

    _output: $ =>
      choice($._print_exp, alias($._print_list, $.exp_list), seq("(", $.exp_list, ")")),

    _print_list: $ => seq($._print_exp, repeat1(seq(",", repeat($._newline), $._print_exp))),

    redirected_io_statement: $ =>
      seq(choice($.print_statement, $.printf_statement), choice(">", ">>"), field("filename", $._print_exp)),

    piped_io_statement: $ =>
      seq(choice($.print_statement, $.printf_statement), choice("|", "|&"), field("command", $._print_exp)),

    // Expressions

    ...expressions("exp", [MATCH, COMPARE, GREATER], "piped_io_exp"),
    ...expressions("print_exp", [MATCH, COMPARE]),

    piped_io_exp: $ =>
      prec.left(PREC.relation, seq(field("command", $._exp), choice("|", "|&"), $.getline_input)),

    _value: $ =>
      choice(
        $._reference,
        $.func_call,
        $.getline_file,
        $.getline_input,
        $.grouping,
        $.indirect_func_call,
        $.number,
        $.regex_constant,
        $.string,
        $.update_exp,
      ),

    // What can have a value put in
    _reference: $ => choice($._name, $.array_ref, $.field_ref),

    _name: $ => choice($.identifier, $.ns_qualified_name),

    ns_qualified_name: $ => seq($.namespace, token.immediate("::"), alias(token.immediate(/[a-zA-Z_][a-zA-Z0-9_]*/), $.identifier)),
    namespace: $ => $.identifier,

    array_ref: $ => seq(choice($._name, $.array_ref), "[", field("index", choice($._exp, $.exp_list)), "]"),

    // `$i++` adds to the field, and `$++i` to the `i`
    field_ref: $ =>
      seq(
        "$",
        choice(
          $._reference,
          $.func_call,
          $.grouping,
          $.number,
          alias($._prefix_update, $.update_exp),
          alias($._field_unary, $.unary_exp),
        ),
      ),

    _field_unary: $ => seq(field("operator", choice("!", "+", "-")), field("argument", choice($._reference, $.number))),

    update_exp: $ =>
      choice($._prefix_update, prec(PREC.update, seq(field("argument", $._reference), field("operator", choice("++", "--"))))),

    _prefix_update: $ => prec(PREC.update, seq(field("operator", choice("++", "--")), field("argument", $._reference))),

    grouping: $ => seq("(", $._exp, ")"),

    exp_list: $ => seq($._exp, repeat1(seq(",", repeat($._newline), $._exp))),

    func_call: $ =>
      choice(
        seq(field("name", $._name), token.immediate("("), optional($.args), ")"),
        seq(choice(...BUILTINS), "(", optional($.args), ")"),
        prec.right(PREC.call, seq("length", optional(seq("(", optional($.args), ")")))),
      ),

    indirect_func_call: $ => seq("@", $.func_call),

    args: $ => list($, $._exp),

    getline_input: $ => prec.right(PREC.call, seq("getline", optional($._reference))),

    getline_file: $ =>
      prec.right(PREC.call, seq("getline", optional($._reference), "<", field("filename", $._value))),

    // Literals

    identifier: _ => /[a-zA-Z_][a-zA-Z0-9_]*/,

    number: _ => /0[xX][0-9a-fA-F]+|([0-9]+\.?[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?/,

    string: $ => seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\r\n]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate(prec(1, /\\(x[0-9a-fA-F]{1,2}|u[0-9a-fA-F]{1,8}|[0-7]{1,3}|\r?\n|[^\r\n])/)),

    regex: $ => seq("/", optional(field("pattern", $.regex_pattern)), token.immediate("/")),

    // A `/` in brackets ends nothing
    regex_pattern: _ => token.immediate(prec(1, /([^\/\\\[\r\n]|\\[^\r\n]|\[\^?\]?([^\]\\\[\r\n]|\\[^\r\n]|\[:[a-z]+:\]|\[)*\])+/)),

    regex_constant: $ => seq("@", $.regex),
  },
});
