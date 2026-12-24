// https://www.tcsh.org/

const PREC = {
  or: 1,
  and: 2,
  bit_or: 3,
  bit_xor: 4,
  bit_and: 5,
  equal: 6,
  compare: 7,
  shift: 8,
  add: 9,
  multiply: 10,
  unary: 11,
};

const next_to = (text) => token.immediate(prec(1, text));
// It goes before any text, however long
const glued = (text) => token.immediate(prec(2, text));

module.exports = grammar({
  name: "csh",

  externals: $ => [
    $.heredoc_start,
    $._heredoc_open,
    $._heredoc_text,
    $.heredoc_end,
    $._command_open,
    $._next_command_open,
    $._command_close,
    $._recovering,
  ],

  extras: $ => [/[ \t\r]/, /\\\r?\n/, $.comment],

  word: $ => $._command_text,

  rules: {
    source_file: $ => seq(optional($._script), optional($.help)),

    // What the scripts of FreeSurfer print of themselves
    help: _ => /BEGINHELP[ \t]*\r?\n(.|\n)*/,

    _script: $ =>
      choice(
        repeat1($._terminator),
        seq(
          repeat($._terminator),
          $._statement,
          repeat(seq(repeat1($._terminator), $._statement)),
          repeat($._terminator),
        ),
      ),

    // The lines of a block, which always end
    _block: $ => seq($._terminator, repeat(choice($._terminator, seq($._statement, $._terminator)))),

    _terminator: $ => choice("\n", ";", "&", $.heredoc_body),

    _statement: $ =>
      choice(
        $._simple,
        $.if_statement,
        $.if_command,
        $.while_statement,
        $.foreach_statement,
        $.switch_statement,
        $.label,
      ),

    _simple: $ =>
      choice(
        $.alias_command,
        $.arithmetic_command,
        $.command,
        $.exit_command,
        $.goto_command,
        $.list,
        $.pipeline,
        $.set_command,
        $.setenv_command,
        $.subshell,
      ),

    label: $ => seq(field("name", alias($._command_text, $.label_name)), next_to(":")),

    // Flow
    if_statement: $ =>
      seq(
        "if",
        field("condition", $._condition),
        "then",
        optional(field("consequence", alias($._block, $.block))),
        repeat(field("alternative", $.else_if_clause)),
        optional(field("alternative", $.else_clause)),
        "endif",
      ),

    // if ! -e $file then
    _condition: $ =>
      choice(
        $.parenthesized_expression,
        $.test_expression,
        $._operand,
        alias($._negated_condition, $.unary_expression),
      ),

    _negated_condition: $ => seq(field("operator", "!"), $._condition),

    else_if_clause: $ =>
      seq(
        "else",
        "if",
        field("condition", $._condition),
        "then",
        optional(field("consequence", alias($._block, $.block))),
      ),

    else_clause: $ => seq("else", optional(field("consequence", alias($._block, $.block)))),

    // Of a single line
    if_command: $ =>
      prec(
        PREC.or - 1,
        seq("if", field("condition", $._condition), field("consequence", choice($._simple, $.if_command))),
      ),

    while_statement: $ =>
      seq("while", field("condition", $.parenthesized_expression), field("body", alias($._block, $.block)), "end"),

    foreach_statement: $ =>
      seq(
        "foreach",
        field("variable", $.variable_name),
        field("value", $.array),
        field("body", alias($._block, $.block)),
        "end",
      ),

    switch_statement: $ =>
      seq(
        "switch",
        "(",
        field("value", repeat($._word)),
        ")",
        repeat1($._terminator),
        repeat($.case_item),
        "endsw",
      ),

    case_item: $ =>
      seq(
        choice(seq("case", repeat1(field("pattern", $._pattern)), choice(":", $._terminator)), alias($._default, "default:")),
        optional(field("body", alias($._case_body, $.block))),
      ),

    _case_body: $ => repeat1(choice($._terminator, seq($._statement, $._terminator))),

    _default: _ => token(prec(1, /default[ \t]*:/)),

    // Commands
    list: $ =>
      choice(
        prec.left(PREC.or, seq($._simple, "||", $._simple)),
        prec.left(PREC.and, seq($._simple, "&&", $._simple)),
      ),

    pipeline: $ => prec.left(PREC.bit_or, seq($._simple, choice("|", alias(/\|[ \t]*&/, "|&")), $._simple)),

    subshell: $ => prec.right(seq("(", optional($._script), ")", repeat($._redirect))),

    command: $ =>
      prec.right(
        seq(
          repeat($._redirect),
          field("name", $.command_name),
          repeat(choice(field("argument", $._word), $._redirect)),
        ),
      ),

    command_name: $ => choice($._command_part, alias($._command_parts, $.concatenation)),

    _command_parts: $ => seq($._command_part, repeat1($._next_part)),

    _command_part: $ => choice(alias($._command_text, $.word), $._quoted, $._substitution),

    // Its last character isn't a colon, which is of a label
    _command_text: _ => /[^\s;&|<>()'"`$\\#]([^\s;&|<>()'"`$\\]*[^\s;&|<>()'"`$\\:])?/,

    alias_command: $ =>
      prec.right(seq("alias", repeat(choice(field("argument", $._word), $.array, $._redirect)))),

    goto_command: $ => seq(choice("goto", "onintr"), optional(field("label", $._word))),

    exit_command: $ => prec.right(seq("exit", optional(choice($._word, $.parenthesized_expression)))),

    setenv_command: $ =>
      prec.right(seq("setenv", optional(seq(field("name", $._name), repeat(field("value", $._word)))), repeat($._redirect))),

    set_command: $ => prec.right(seq("set", repeat($.flag), repeat($.assignment), repeat($._redirect))),

    flag: _ => /-[a-z]+/,

    assignment: $ =>
      prec.right(
        seq(
          field("name", $._name),
          optional($.subscript),
          optional(seq("=", optional(field("value", choice($._word, $.array))))),
        ),
      ),

    _name: $ => choice($.variable_name, $.expansion),

    variable_name: _ => token(prec(-1, /[A-Za-z_]\w*/)),

    array: $ => seq("(", repeat(choice($._word, $.array, ";", "&&", "||", ">")), ")"),

    // @ n = $n + 1
    arithmetic_command: $ =>
      seq(
        "@",
        optional(
          seq(
            field("name", $._name),
            optional($.subscript),
            choice(
              seq(field("operator", choice("=", "+=", "-=", "*=", "/=", "%=", "^=", "&=", "|=")), field("value", $._expression)),
              field("operator", choice("++", "--")),
            ),
          ),
        ),
      ),

    // Expressions
    parenthesized_expression: $ => seq("(", optional($._expression), ")"),

    _expression: $ =>
      choice(
        $.binary_expression,
        $.unary_expression,
        $.test_expression,
        $.parenthesized_expression,
        $.command_status,
        $._operand,
      ),

    // { grep -q x y }
    command_status: $ => seq("{", $._simple, "}"),

    unary_expression: $ => prec(PREC.unary, seq(field("operator", choice("!", "~", "-")), $._expression)),

    test_expression: $ => prec(PREC.unary, seq(field("operator", $.test_operator), $._operand)),

    test_operator: _ => token(prec(1, /-[A-Za-z][A-Za-z:]*/)),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "||"],
          [PREC.and, "&&"],
          [PREC.bit_or, "|"],
          [PREC.bit_xor, "^"],
          [PREC.bit_and, "&"],
          [PREC.equal, "==", "!=", "=~", "!~"],
          [PREC.compare, "<", ">", "<=", ">="],
          [PREC.shift, "<<", ">>"],
          [PREC.add, "+", "-"],
          [PREC.multiply, "*", "/", "%"],
        ].map(([level, ...signs]) =>
          prec.left(level, seq($._expression, field("operator", choice(...signs)), $._expression)),
        ),
      ),

    // Redirections
    _redirect: $ => choice($.file_redirect, $.heredoc_redirect),

    file_redirect: $ =>
      seq(field("operator", choice("<", ">", ">>", alias(/>>?[ \t]*&?[ \t]*!?/, ">&"))), field("target", $._word)),

    heredoc_redirect: $ => seq("<<", $.heredoc_start),

    heredoc_body: $ =>
      seq(
        $._heredoc_open,
        repeat(
          choice(
            alias($._heredoc_text, $.heredoc_content),
            alias(next_to(/[^$`\\\n]+|\n|\\/), $.heredoc_content),
            alias(glued(/\\[$`\\]/), $.escape_sequence),
            ...pieces($),
          ),
        ),
        $.heredoc_end,
      ),

    // Words
    _word: $ => choice($._part, $.concatenation),

    concatenation: $ => seq($._part, repeat1($._next_part)),

    _part: $ => choice(alias($._text, $.word), $._quoted, $._substitution),

    _next_part: $ => choice(alias($._next_text, $.word), $._next_quoted, $._next_substitution),

    _text: _ => /[^\s;&|<>()'"`$\\#]([^\s;&|<>()'"`$\\])*/,

    _next_text: _ => next_to(/[^\s;&|<>()'"`$\\]+/),

    // One of an expression, where a sign with nothing around it is an operator
    _operand: $ => choice($._operand_part, alias($._operand_parts, $.concatenation)),

    _operand_parts: $ =>
      seq(
        choice($._operand_part, alias("{", $.word)),
        repeat1(choice(alias($._next_operand_text, $.word), $._next_quoted, $._next_substitution)),
      ),

    _operand_part: $ =>
      choice(alias($._operand_text, $.word), alias($.test_operator, $.word), $._quoted, $._substitution),

    _operand_text: _ => token(prec(-1, /[^\s;&|<>()'"`$\\#=!{}][^\s;&|<>()'"`$\\=!]*/)),

    _next_operand_text: _ => next_to(/[^\s;&|<>()'"`$\\=!]+/),

    // One of a `case`, up to its colon
    _pattern: $ => choice($._pattern_part, alias($._pattern_parts, $.concatenation)),

    _pattern_parts: $ =>
      seq($._pattern_part, repeat1(choice(alias($._next_pattern_text, $.word), $._next_quoted, $._next_substitution))),

    _pattern_part: $ => choice(alias($._pattern_text, $.word), $._quoted, $._substitution),

    _pattern_text: _ => token(prec(1, /[^\s:;&|<>()'"`$\\#][^\s:;&|<>()'"`$\\]*/)),

    _next_pattern_text: _ => next_to(/[^\s:;&|<>()'"`$\\]+/),

    // Quotes
    _quoted: $ => choice($.escape_sequence, $.raw_string, $.string),

    _next_quoted: $ =>
      choice(
        alias(next_to(/\\[^\r\n]/), $.escape_sequence),
        alias(next_to(/'(\\\r?\n|[^'\n])*'/), $.raw_string),
        alias($._next_string, $.string),
      ),

    escape_sequence: _ => /\\[^\r\n]/,

    raw_string: _ => /'(\\\r?\n|[^'\n])*'/,

    string: $ => seq('"', $._string_rest),

    _next_string: $ => seq(next_to('"'), $._string_rest),

    _string_rest: $ =>
      seq(repeat(choice(alias(next_to(/([^$`"\\\n]|\\\r?\n|\\)+/), $.string_content), ...pieces($))), next_to('"')),

    // Substitutions
    _substitution: $ => choice($.command_substitution, $.expansion, "$"),

    _next_substitution: $ =>
      choice(alias($._next_command_substitution, $.command_substitution), alias($._next_expansion, $.expansion), next_to("$")),

    command_substitution: $ => seq(alias($._command_open, "`"), optional($._script), alias($._command_close, "`")),

    _next_command_substitution: $ =>
      seq(alias($._next_command_open, "`"), optional($._script), alias($._command_close, "`")),

    expansion: $ => choice(seq("$", $._expanded), seq("${", $._braced)),

    _next_expansion: $ => choice(seq(next_to("$"), $._expanded), seq(next_to("${"), $._braced)),

    _expanded: $ => prec.right(seq($._expanded_name, optional($.subscript), repeat($.modifier))),

    _braced: $ =>
      seq($._expanded_name, optional($.subscript), repeat($.modifier), next_to("}"), repeat($.modifier)),

    _expanded_name: $ =>
      choice(
        seq(
          optional(field("operator", choice(glued("#"), glued("?"), glued("%")))),
          choice(
            alias(glued(/[A-Za-z_]\w*/), $.variable_name),
            alias(glued(/\d+|[*$<!_]/), $.special_variable_name),
          ),
        ),
        alias(choice(glued("#"), glued("?")), $.special_variable_name),
      ),

    // $argv[2-$n]
    subscript: $ =>
      seq(
        glued("["),
        repeat(choice($._next_substitution, $._substitution, alias(next_to(/[^\s$`\]]+/), $.word), alias(/[^\s$`\]]+/, $.word))),
        "]",
      ),

    // $file:t:r
    modifier: _ => glued(/:[ag]*([hterulqxQ&]|s\/[^\/\n"]*\/[^\/\n"\s]*\/?)/),

    comment: _ => token(prec(-1, /#[^\n]*/)),
  },
});

// What is put in a text
function pieces($) {
  return [
    alias($._next_command_substitution, $.command_substitution),
    alias($._next_expansion, $.expansion),
    next_to("$"),
  ];
}
