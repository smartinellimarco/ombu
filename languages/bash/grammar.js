// https://www.gnu.org/software/bash/manual/bash.html#Shell-Grammar
// https://pubs.opengroup.org/onlinepubs/9799919799/utilities/V3_chap02.html

// A word is a row of pieces with nothing between them: text, quotes and expansions. What changes from a
// place to another is only where its text ends.

const PREC = {
  comma: 1,
  assign: 2,
  ternary: 3,
  or: 4,
  and: 5,
  bitOr: 6,
  bitXor: 7,
  bitAnd: 8,
  equal: 9,
  compare: 10,
  shift: 11,
  add: 12,
  multiply: 13,
  power: 14,
  unary: 15,
  postfix: 16,
};

const ARITHMETIC = [
  [prec.left, PREC.comma, ","],
  [prec.right, PREC.assign, choice("=", "+=", "-=", "*=", "/=", "%=", "<<=", ">>=", "&=", "^=", "|=")],
  [prec.left, PREC.or, "||"],
  [prec.left, PREC.and, "&&"],
  [prec.left, PREC.bitOr, "|"],
  [prec.left, PREC.bitXor, "^"],
  [prec.left, PREC.bitAnd, "&"],
  [prec.left, PREC.equal, choice("==", "!=")],
  [prec.left, PREC.compare, choice("<", "<=", ">", ">=")],
  [prec.left, PREC.shift, choice("<<", ">>")],
  [prec.left, PREC.add, choice("+", "-")],
  [prec.left, PREC.multiply, choice("*", "/", "%")],
  [prec.right, PREC.power, "**"],
];

const UNARY_TESTS = [
  "-a", "-b", "-c", "-d", "-e", "-f", "-g", "-h", "-k", "-n", "-o", "-p", "-r", "-s", "-t", "-u", "-v", "-w", "-x",
  "-z", "-G", "-L", "-N", "-O", "-R", "-S",
];
const BINARY_TESTS = ["-ef", "-eq", "-ge", "-gt", "-le", "-lt", "-ne", "-nt", "-ot"];

const immediate = (...tokens) => choice(...tokens.map(it => alias(token.immediate(prec(1, it)), it)));

const binary = (associate, precedence, left, operator, right) =>
  associate(precedence, seq(field("left", left), field("operator", operator), field("right", right)));

module.exports = grammar({
  name: "bash",

  // `${#-x}` is the length of `$-`, or `$#` with a default
  conflicts: $ => [[$._test, $._unknown_unary_test], [$._special_name, $.expansion]],

  externals: $ => [
    $._concat,
    $._regex_concat,
    $._arithmetic_concat,
    $._assigned,
    $._declared,
    $._entry_open,
    $.file_descriptor,
    $._dollar,
    $._string_dollar,
    $._backtick_open,
    $._backtick_close,
    $._arithmetic_open,
    $._command_arithmetic_open,
    $._heredoc_arrow,
    $._heredoc_arrow_dash,
    $.heredoc_start,
    $._heredoc_body_start,
    $._heredoc_text,
    $.heredoc_end,
    $._heredoc_end_with_tabs,
    /\n/,
    $._continued_end,
    $._recovering,
  ],

  extras: $ => [/\s/, /\\\r?\n/, $.comment, $.heredoc_body],

  word: $ => $.word,

  rules: {
    program: $ => seq(optional($._statements), optional($._continued_end)),

    // What a bracket closes needs no `;` at its end, and what a word does (`done`) needs it
    _statements: $ => seq(repeat($._terminated), $._statement, optional($._terminator)),

    _body: $ => seq(repeat($._terminated), choice($._terminated, $._closed_statement)),

    _terminated: $ => seq($._statement, $._terminator),

    _terminator: _ => choice(";", /\n/, "&"),

    _statement: $ => choice($.list, $._pipeline),

    _closed_statement: $ => choice($._closed_pipelines, $.function_definition, alias($._closed_list, $.list)),

    list: $ => prec.left(seq($._statement, choice("&&", "||"), $._statement)),
    _closed_list: $ => seq($._statement, choice("&&", "||"), $._closed_pipelines),

    _pipeline: $ => choice($._command, $.negated_command, $.pipeline, $.time_command),

    _closed_pipelines: $ =>
      choice($._closed, alias($._closed_pipeline, $.pipeline), alias($._closed_negated, $.negated_command)),

    pipeline: $ => seq(repeat1($._piped), $._command),
    _closed_pipeline: $ => seq(repeat1($._piped), $._closed),
    _piped: $ => seq($._command, choice("|", "|&")),

    negated_command: $ => seq("!", $._pipeline),
    _closed_negated: $ => seq("!", $._closed_pipelines),

    time_command: $ => prec.right(seq("time", optional("-p"), optional($._pipeline))),

    _command: $ =>
      choice(
        $._closed,
        $._prefixes,
        $.command,
        $.declaration_command,
        $.function_definition,
        $.redirected_statement,
        $.unset_command,
      ),

    // Commands with others inside
    _closed: $ =>
      choice(
        $.arithmetic_command,
        $.c_style_for_statement,
        $.case_statement,
        $.compound_statement,
        $.for_statement,
        $.if_statement,
        $.subshell,
        $.test_command,
        $.test_definition,
        $.while_statement,
      ),

    redirected_statement: $ => seq(field("body", $._closed), repeat1(field("redirect", $._redirect))),

    compound_statement: $ => seq("{", optional($._body), "}"),

    subshell: $ => seq("(", $._statements, ")"),

    arithmetic_command: $ => seq(alias($._command_arithmetic_open, "(("), optional($._arithmetic), "))"),

    if_statement: $ =>
      seq(
        "if",
        field("condition", $._body),
        "then",
        optional($._body),
        repeat($.elif_clause),
        optional($.else_clause),
        "fi",
      ),

    elif_clause: $ => seq("elif", field("condition", $._body), "then", optional($._body)),

    else_clause: $ => seq("else", optional($._body)),

    while_statement: $ => seq(choice("while", "until"), field("condition", $._body), field("body", $.do_group)),

    do_group: $ => seq("do", optional($._body), "done"),

    for_statement: $ =>
      seq(
        choice("for", "select"),
        field("variable", $._name),
        choice(seq("in", repeat(field("value", $._word)), choice(";", /\n/)), optional(choice(";", /\n/))),
        field("body", choice($.do_group, $.compound_statement)),
      ),

    c_style_for_statement: $ =>
      seq(
        "for",
        alias($._command_arithmetic_open, "(("),
        field("initializer", optional($._arithmetic)),
        ";",
        field("condition", optional($._arithmetic)),
        ";",
        field("update", optional($._arithmetic)),
        "))",
        optional(choice(";", /\n/)),
        field("body", choice($.do_group, $.compound_statement)),
      ),

    case_statement: $ =>
      seq(
        "case",
        field("value", $._word),
        "in",
        repeat($.case_item),
        optional(alias($.last_case_item, $.case_item)),
        "esac",
      ),

    case_item: $ =>
      seq($._patterns, optional($._statements), field("termination", choice(";;", ";&", ";;&"))),

    last_case_item: $ => seq($._patterns, optional($._body)),

    _patterns: $ => seq(optional("("), field("value", $._word), repeat(seq("|", field("value", $._word))), ")"),

    function_definition: $ =>
      seq(
        choice(
          seq("function", field("name", $.word), optional(seq("(", ")"))),
          seq(field("name", $.word), "(", ")"),
        ),
        field("body", choice($._closed, $.redirected_statement)),
      ),

    // @test "a name" { … }, of Bats
    // https://bats-core.readthedocs.io/en/stable/writing-tests.html
    test_definition: $ =>
      seq(
        "@test",
        field("name", $.test_name),
        field("body", $.compound_statement),
      ),

    test_name: $ => repeat1($._word),

    // Simple commands
    command: $ =>
      seq(
        optional($._prefixes),
        field("name", $.command_name),
        repeat(choice(field("argument", $._word), field("redirect", $._redirect))),
      ),

    command_name: $ => $._word,

    _prefixes: $ => repeat1(choice($.variable_assignment, field("redirect", $._redirect))),

    declaration_command: $ =>
      seq(
        choice("declare", "export", "local", "readonly", "typeset"),
        repeat(choice($._word, $.variable_assignment, $._declared_name, field("redirect", $._redirect))),
      ),

    unset_command: $ =>
      seq(choice("unset", "unsetenv"), repeat(choice($._word, $._declared_name, field("redirect", $._redirect)))),

    _declared_name: $ => alias($._declared, $.variable_name),

    variable_assignment: $ =>
      prec.right(
        seq(
          field("name", choice(alias($._assigned, $.variable_name), alias($._assigned_subscript, $.subscript))),
          alias(token.immediate(/\+?=/), "="),
          optional(choice(field("value", $.array), seq($._concat, field("value", $._word)))),
        ),
      ),

    _assigned_subscript: $ => seq(field("name", alias($._assigned, $.variable_name)), $._index),

    // Redirections
    _redirect: $ => choice($.file_redirect, $.heredoc_redirect, $.herestring_redirect),

    file_redirect: $ =>
      seq(
        field("descriptor", optional($.file_descriptor)),
        choice("<", ">", ">>", ">|", "<>", "<&", ">&", "&>", "&>>"),
        field("destination", $._word),
      ),

    herestring_redirect: $ => seq(field("descriptor", optional($.file_descriptor)), "<<<", $._word),

    heredoc_redirect: $ =>
      seq(
        field("descriptor", optional($.file_descriptor)),
        choice(alias($._heredoc_arrow, "<<"), alias($._heredoc_arrow_dash, "<<-")),
        $.heredoc_start,
      ),

    // It starts where its line ends, whatever the line goes on with after `<<EOF`. The one of a `<<-` is indented
    heredoc_body: $ =>
      seq(
        $._heredoc_body_start,
        optional($.heredoc_content),
        choice($.heredoc_end, field("indented", alias($._heredoc_end_with_tabs, $.heredoc_end))),
      ),

    heredoc_content: $ => repeat1(choice($._heredoc_text, $._expansion)),

    // Tests
    test_command: $ =>
      choice(
        seq("[", optional($._test), repeat(field("redirect", $._redirect)), "]"),
        seq("[[", $._extended_test, "]]"),
      ),

    _test: $ =>
      choice(
        $._word,
        $._negated_test,
        $._unary_test,
        alias($._binary_test, $.binary_expression),
        alias($._unknown_binary_test, $.binary_expression),
        alias($._unknown_unary_test, $.unary_expression),
        alias($._parenthesized_test, $.parenthesized_expression),
      ),

    _negated_test: $ => alias($._not_test, $.unary_expression),

    _not_test: $ => prec(PREC.unary, seq(field("operator", choice("!", alias("\\!", "!"))), $._test)),

    _unary_test: $ => alias($._unary_word_test, $.unary_expression),

    _unary_word_test: $ =>
      prec(PREC.unary, seq(field("operator", alias(choice(...UNARY_TESTS), $.test_operator)), optional($._word))),

    _parenthesized_test: $ => seq("\\(", $._test, "\\)"),

    _comparison: $ =>
      prec(
        PREC.compare,
        seq(
          field("left", $._word),
          field(
            "operator",
            choice("=", "==", "!=", "\\<", "\\>", alias(choice(...BINARY_TESTS), $.test_operator)),
          ),
          field("right", $._word),
        ),
      ),

    _binary_test: $ =>
      choice(
        $._comparison,
        binary(prec.left, PREC.and, $._test, alias("-a", $.test_operator), $._test),
        binary(prec.left, PREC.or, $._test, alias("-o", $.test_operator), $._test),
      ),

    // [ $a $is $b ], where only the shell knows the operator
    _unknown_binary_test: $ => seq(field("left", $._word), field("operator", $._word), field("right", $._word)),
    _unknown_unary_test: $ => prec.dynamic(-1, seq(field("operator", $._word), choice($._word, $._unary_test, alias($._comparison, $.binary_expression)))),

    _extended_test: $ =>
      choice(
        $._word,
        $._unary_test,
        alias($._not_extended_test, $.unary_expression),
        alias($._binary_extended_test, $.binary_expression),
        alias($._parenthesized_extended_test, $.parenthesized_expression),
      ),

    _not_extended_test: $ => prec(PREC.unary, seq(field("operator", "!"), $._extended_test)),

    _parenthesized_extended_test: $ => seq("(", $._extended_test, ")"),

    _binary_extended_test: $ =>
      choice(
        prec(
          PREC.compare,
          seq(
            field("left", $._word),
            field(
              "operator",
              choice("=", "==", "!=", "<", ">", alias(choice(...BINARY_TESTS), $.test_operator)),
            ),
            field("right", $._word),
          ),
        ),
        prec(PREC.compare, seq(field("left", $._word), field("operator", "=~"), field("right", $.regex))),
        binary(prec.left, PREC.and, $._extended_test, "&&", $._extended_test),
        binary(prec.left, PREC.or, $._extended_test, "||", $._extended_test),
      ),

    // ^(a|"b c")$, with blanks only between brackets
    regex: $ => prec.right(seq($._regex_piece, repeat(seq($._regex_concat, $._regex_piece)))),

    _regex_piece: $ =>
      choice(token(prec(1, /([^\s()"'`$\\]|\\.|\[\^?\]?[^\s\]]*\])+/)), $._regex_group, $._quoted, $._expansion, $._dollar),

    _regex_group: $ =>
      seq(
        "(",
        repeat(choice(token(prec(1, /([^()"'`$\\]|\\.)+/)), $._regex_group, $._quoted, $._expansion, $._dollar)),
        ")",
      ),

    // Words
    _word: $ => choice($._piece, $.concatenation),

    concatenation: $ =>
      prec.right(seq($._piece, repeat1(seq($._concat, choice($._piece, alias($._hash_word, $.word)))))),

    _piece: $ =>
      choice(
        $.brace_expression,
        $.extglob_pattern,
        $.word,
        $._quoted,
        $._expansion,
        $.process_substitution,
        alias($._dollar, $.word),
      ),

    word: _ => /([^\s|&;()<>"'`$\\#]|\\[^\r\n])([^\s|&;()<>"'`$\\]|\\[^\r\n])*/,

    // The `#b` of `$a#b`
    _hash_word: _ => token(prec(1, /#([^\s|&;()<>"'`$\\]|\\[^\r\n])*/)),

    // {1..10}
    brace_expression: _ => token(prec(1, /\{(-?\d+|[a-zA-Z])\.\.(-?\d+|[a-zA-Z])(\.\.-?\d+)?\}/)),

    // *.@(jpg|png)
    extglob_pattern: $ =>
      seq(
        alias(token(prec(1, /([^\s|&;()<>"'`$\\#]|\\[^\r\n])*[?*+@!]\(/)), "("),
        optional($._word),
        repeat(seq("|", optional($._word))),
        ")",
      ),

    array: $ => seq("(", repeat(choice($._word, $.array_entry)), ")"),

    // [key]=value
    array_entry: $ =>
      prec.right(
        seq(
          alias($._entry_open, "["),
          field("key", $._index_value),
          "]",
          alias(token.immediate(/\+?=/), "="),
          optional(seq($._concat, field("value", $._word))),
        ),
      ),

    // Quotes
    _quoted: $ => choice($.ansi_c_string, $.raw_string, $.string),

    raw_string: _ => /'[^']*'/,

    ansi_c_string: _ => /\$'([^'\\]|\\(.|\r?\n))*'/,

    string: $ =>
      seq(
        choice('"', '$"'),
        repeat(choice($.string_content, $.escape_sequence, $._expansion, alias($._string_dollar, $.string_content))),
        token.immediate('"'),
      ),

    // In pieces, or a `#` in it is a comment from its first `\` on
    string_content: _ =>
      prec.right(repeat1(choice(token.immediate(prec(1, /[^"`$\\]+/)), token.immediate(prec(1, /\\[^"`$\\\r\n]/))))),

    escape_sequence: _ => token.immediate(/\\(["`$\\]|\r?\n)/),

    // Expansions
    _expansion: $ =>
      choice($.arithmetic_expansion, $.command_substitution, $.expansion, $.simple_expansion),

    simple_expansion: $ => seq("$", choice($._name_here, $._special_name)),

    _name: $ => alias(/[a-zA-Z_]\w*/, $.variable_name),

    _name_here: $ => alias(token.immediate(prec(1, /[a-zA-Z_]\w*|\d/)), $.variable_name),

    _special_name: $ =>
      alias(choice(...["*", "@", "?", "!", "#", "-", "$"].map(it => token.immediate(prec(1, it)))), $.special_variable_name),

    command_substitution: $ =>
      choice(
        seq("$(", optional($._statements), ")"),
        seq(alias($._backtick_open, "`"), optional($._statements), alias($._backtick_close, "`")),
      ),

    process_substitution: $ => seq(choice("<(", ">("), optional($._statements), ")"),

    arithmetic_expansion: $ =>
      choice(
        seq(alias($._arithmetic_open, "$(("), optional($._arithmetic), "))"),
        seq("$[", optional($._arithmetic), "]"),
      ),

    expansion: $ =>
      seq(
        "${",
        optional(
          choice(
            // ${x}, ${#x}, ${!x}, ${x[1]:-y}
            seq(
              optional(field("operator", immediate("#", "!"))),
              $._parameter,
              optional(choice($._default, $._removal, $._replacement, $._case, $._slice, $._transform)),
            ),
            // ${!x*}
            seq(field("operator", immediate("!")), $._expanded_name, field("operator", immediate("*", "@"))),
          ),
        ),
        "}",
      ),

    _parameter: $ => prec.right(choice($._expanded_name, alias($._expanded_subscript, $.subscript), $._special_name)),

    _expanded_name: $ => alias($._expanded_word, $.variable_name),

    _expanded_word: _ => token.immediate(prec(1, /\w+/)),

    _expanded_subscript: $ => seq(field("name", $._expanded_name), $._index),

    _default: $ =>
      seq(field("operator", immediate(":-", ":=", ":?", ":+", "-", "=", "?", "+")), repeat($._value_piece)),

    _removal: $ => seq(field("operator", immediate("##", "#", "%%", "%")), optional($.pattern)),

    _replacement: $ =>
      seq(
        field("operator", immediate("//", "/#", "/%", "/")),
        optional(alias($._slash_pattern, $.pattern)),
        optional(seq(field("operator", immediate("/")), repeat($._value_piece))),
      ),

    _case: $ => seq(field("operator", immediate("^^", "^", ",,", ",")), optional($.pattern)),

    _slice: $ =>
      seq(
        field("operator", immediate(":")),
        optional($._arithmetic),
        optional(seq(field("operator", ":"), optional($._arithmetic))),
      ),

    // ${x@Q}. A token of one letter would be a keyword to the parser, and looked for in the whole of `Q}`
    _transform: $ => seq(field("operator", immediate("@")), field("operator", alias($._expanded_word, $.transformation))),

    // Its text goes up to the `}`, blanks and all. A quote alone there is a letter: "${a:-don't}"
    _value_piece: $ =>
      choice(
        alias(token.immediate(/([^}"'`$\\]|\\(.|\r?\n))+/), $.word),
        alias(token.immediate("'"), $.word),
        $._quoted_here,
        $._expansion,
        alias($._dollar, $.word),
      ),

    pattern: $ =>
      repeat1(
        choice(
          token.immediate(prec(1, /([^}"'`$\\]|\\(.|\r?\n))+/)),
          token.immediate("'"),
          $._quoted_here,
          $._expansion,
          $._dollar,
        ),
      ),

    _slash_pattern: $ =>
      repeat1(
        choice(
          token.immediate(/([^}\/"'`$\\]|\\(.|\r?\n))+/),
          token.immediate("'"),
          $._quoted_here,
          $._expansion,
          $._dollar,
        ),
      ),

    _quoted_here: $ =>
      choice($.ansi_c_string, $.string, alias(token.immediate(/'[^'}]*\}?'/), $.raw_string)),

    // Arithmetic
    _arithmetic: $ =>
      choice(
        $._operand,
        alias($._arithmetic_concatenation, $.concatenation),
        $.binary_expression,
        $.parenthesized_expression,
        $.postfix_expression,
        $.ternary_expression,
        $.unary_expression,
      ),

    _operand: $ =>
      choice(
        $.number,
        $._name,
        $.raw_string,
        $.string,
        $.subscript,
        $._expansion,
      ),

    // 0x$(cat a) and 10#$b
    _arithmetic_concatenation: $ => prec.right(seq($._operand, repeat1(seq($._arithmetic_concat, $._operand)))),

    number: _ => /0[xX][0-9a-fA-F]*|\d+(#[0-9a-zA-Z@_]*)?/,

    subscript: $ => seq(field("name", $._name), $._index),

    _index: $ => seq(alias(token.immediate("["), "["), field("index", $._index_value), "]"),

    _index_value: $ =>
      choice(
        $._arithmetic,
        alias(choice("@", "*"), $.word),
        alias(token(/[^\]$"'`\\\s]*[.:~][^\]$"'`\\]*/), $.word),
      ),

    parenthesized_expression: $ => seq("(", $._arithmetic, ")"),

    unary_expression: $ =>
      prec(PREC.unary, seq(field("operator", choice("!", "~", "-", "+", "++", "--")), $._arithmetic)),

    postfix_expression: $ => prec(PREC.postfix, seq($._arithmetic, field("operator", choice("++", "--")))),

    ternary_expression: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $._arithmetic),
          "?",
          field("consequence", $._arithmetic),
          ":",
          field("alternative", $._arithmetic),
        ),
      ),

    binary_expression: $ =>
      choice(
        ...ARITHMETIC.map(([associate, precedence, operator]) =>
          binary(associate, precedence, $._arithmetic, operator, $._arithmetic),
        ),
      ),

    comment: _ => token(prec(-10, /#.*/)),
  },
});
