// inherits: bash
// https://zsh.sourceforge.io/Doc/Release/Shell-Grammar.html
// https://zsh.sourceforge.io/Doc/Release/Expansion.html

const TESTS_OF_TWO = [...BINARY_TESTS, "-after", "-before", "-pcre-match", "-regex-match"];
const TESTS_OF_ONE = [...UNARY_TESTS, "-between", "-current", "-prefix", "-suffix"];

const ARITHMETIC_OF_ZSH = [
  ...ARITHMETIC,
  [prec.right, PREC.assign, choice("&&=", "**=", "^^=", "||=")],
  [prec.left, PREC.or, "^^"],
];

// What is between `${` and `}`. Outside of a string a quote there is a quote and a `{` has its `}`, and inside of one both
// are letters: "${a:-don't {}"
const expansion_rules = (place, { text, line, pieces }) => {
  const its = rule => `_${place}_${rule}`;

  return {
    [its("expansion")]: $ =>
      seq(
        "${",
        optional($.expansion_flags),
        repeat(field("operator", $._prefix)),
        optional(
          choice(
            seq(
              $[its("parameter")],
              optional(
                choice(
                  $[its("default")],
                  $[its("removal")],
                  $[its("replacement")],
                  $[its("modifiers")],
                  $._slice,
                  $._zip,
                ),
              ),
            ),
            // ${(%):-%n}
            seq(field("operator", immediate(":-", "::=", ":=", ":?", ":+")), repeat($[its("piece")])),
          ),
        ),
        "}",
      ),

    [its("parameter")]: $ => choice($[its("parameter_name")], alias($[its("subscript")], $.subscript)),

    [its("parameter_name")]: $ => choice($._expanded_name, $._sign, $[its("nested")]),

    [its("subscript")]: $ => prec.right(seq(field("name", $[its("parameter_name")]), repeat1($._index))),

    [its("nested")]: $ => pieces($),

    [its("default")]: $ =>
      seq(field("operator", immediate(":-", "-", "::=", ":=", "=", ":?", "?", ":+", "+")), repeat($[its("piece")])),

    [its("removal")]: $ =>
      seq(field("operator", immediate(":#", ":%%", ":%", "##", "#", "%%", "%")), optional(alias($[its("pattern")], $.pattern))),

    [its("replacement")]: $ =>
      seq(
        field("operator", immediate("//", ":/", "/#", "/%", "/")),
        optional(alias($[its("slash_pattern")], $.pattern)),
        optional(seq(field("operator", immediate("/")), repeat($[its("piece")]))),
      ),

    // ${a:t:r} and ${a:s/b/c/}
    [its("modifiers")]: $ =>
      choice(
        seq(repeat1($._expansion_modifier), optional($[its("substitution")])),
        $[its("substitution")],
      ),

    [its("substitution")]: $ =>
      seq(alias($._substitution_start, $.expansion_modifier), repeat(alias($[its("piece")], $.pattern))),

    [its("piece")]: $ =>
      choice(alias(token.immediate(text), $.word), pieces($), alias($._dollar, $.word), ...line($, its("piece"))),

    [its("pattern")]: $ =>
      repeat1(choice(token.immediate(prec(1, text)), pieces($), $._dollar, ...line($, its("piece")))),

    [its("slash_pattern")]: $ =>
      repeat1(
        choice(
          token.immediate(new RegExp(text.source.replace("[^", "[^/"))),
          pieces($),
          $._dollar,
          ...line($, its("piece")),
        ),
      ),
  };
};

module.exports = grammar(module.exports, {
  name: "zsh",

  conflicts: $ => [[$._test, $._unknown_unary_test], [$._special_name, $._prefix], [$._sign, $._prefix], [$._sign, $.simple_expansion]],

  externals: ($, original) => [
    ...original,
    $._array_open,
    $._braced_name,
    $._braced_word,
    $._case_open,
    $._group_open,
    $._index_open,
    $._key_open,
    $._length_sign,
    $._variable_modifier,
    $.expansion_flags,
  ],

  rules: {
    _statements: $ => choice(";", seq(optional(";"), repeat($._terminated), $._statement, optional(seq($._terminator, optional(";"))))),

    _terminated: $ => seq($._statement, $._terminator, optional(";")),

    _body: $ => choice(";", seq(optional(";"), repeat($._terminated), $._terminated), $._closed_body),

    // What ends in a bracket or in a word that closes it, with nothing after it
    _closed_body: $ => seq(optional(";"), repeat($._terminated), $._closed_statement),

    _terminator: _ =>
      choice(
        /\n/,
        alias(/;([ \t]+;)*/, ";"),
        alias(/&([ \t]*;)?/, "&"),
        alias(/&!([ \t]*;)?/, "&!"),
        alias(/&\|([ \t]*;)?/, "&|"),
      ),

    _pipeline: ($, original) => choice(original, $.coprocess_statement),

    _closed: ($, original) => choice(original, $.always_statement, $.foreach_statement, $.repeat_statement),

    redirected_statement: ($, original) => prec(1, original),

    coprocess_statement: $ => seq("coproc", $._pipeline),

    // Blocks
    compound_statement: $ => seq("{", optional($._statements), "}"),

    always_statement: $ =>
      seq(field("body", $.compound_statement), "always", field("always", $.compound_statement)),

    _loop_body: $ => prec(1, choice($.do_group, $.compound_statement)),

    // What a `for`, a `repeat` or an `if` has can be a command alone, and then nothing closes it: for a (b c) print $a
    _open_statement: $ =>
      choice(
        alias($._open_for, $.for_statement),
        alias($._open_c_style_for, $.c_style_for_statement),
        alias($._open_repeat, $.repeat_statement),
        alias($._open_if, $.if_statement),
        alias($._open_function, $.function_definition),
      ),

    _open_body: $ => prec.right(-1, field("body", $._statement)),

    _statement: ($, original) => choice(original, $._open_statement),

    do_group: $ => seq("do", optional($._body), "done"),

    if_statement: $ =>
      choice(
        seq(
          "if",
          field("condition", $._body),
          "then",
          optional($._body),
          repeat($.elif_clause),
          optional($.else_clause),
          "fi",
        ),
        prec.right(
          1,
          seq(
            "if",
            field("condition", $._closed_body),
            field("body", $.compound_statement),
            repeat(alias($._short_elif, $.elif_clause)),
            optional(alias($._short_else, $.else_clause)),
          ),
        ),
      ),

    _open_if: $ => seq("if", field("condition", $._closed_body), $._open_body),

    elif_clause: $ => seq("elif", field("condition", $._body), "then", optional($._body)),
    _short_elif: $ => seq("elif", field("condition", $._closed_body), field("body", $.compound_statement)),

    else_clause: $ => seq("else", optional($._body)),
    _short_else: $ => seq("else", field("body", $.compound_statement)),

    while_statement: $ =>
      seq(
        choice("while", "until"),
        choice(
          seq(field("condition", $._body), field("body", $.do_group)),
          seq(field("condition", $._closed_body), field("body", $.compound_statement)),
        ),
      ),

    for_statement: $ => seq(choice("for", "select"), choice($._loop_names, $._loop_values), field("body", $._loop_body)),
    _open_for: $ => seq(choice("for", "select"), $._loop_values, $._open_body),

    // a b in c d;   a (b c)
    _loop_values: $ =>
      prec.right(
        seq(
          $._loop_names,
          choice(
            seq("in", repeat(field("value", $._word)), choice(";", /\n/)),
            seq("(", repeat(field("value", $._word)), ")", optional(choice(";", /\n/))),
            choice(";", /\n/),
          ),
        ),
      ),

    _loop_names: $ => repeat1(field("variable", $._loop_name)),

    _loop_name: $ => alias(/[a-zA-Z_]\w*|\d+/, $.variable_name),

    foreach_statement: $ =>
      seq("foreach", $._loop_values, choice(seq(field("body", $._body), "end"), field("body", $.do_group))),

    c_style_for_statement: $ => seq($._loop_steps, field("body", $._loop_body)),
    _open_c_style_for: $ => seq($._loop_steps, $._open_body),

    _loop_steps: $ =>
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
      ),

    repeat_statement: $ => seq($._loop_count, field("body", $._loop_body)),
    _open_repeat: $ => seq($._loop_count, $._open_body),

    _loop_count: $ => seq("repeat", field("count", $._word), optional(choice(";", /\n/))),

    case_statement: $ =>
      seq(
        "case",
        field("value", $._word),
        optional(";"),
        choice(seq("in", optional(";"), optional($._cases), "esac"), seq("{", optional($._cases), "}")),
      ),

    _cases: $ =>
      choice(
        repeat1($.case_item),
        seq(repeat($.case_item), alias($.last_case_item, $.case_item)),
      ),

    case_item: $ =>
      seq($._patterns, optional($._statements), field("termination", choice(";;", ";&", ";|", ";;&"))),

    last_case_item: $ => seq($._patterns, optional($._statements)),

    // `(a|b)` is the pattern with its brackets, and `(a|b)*)` is one that starts with a group
    _patterns: $ => seq(optional(alias($._case_open, "(")), optional($._pattern), repeat(seq("|", optional($._pattern))), ")"),

    _pattern: $ => repeat1(field("value", $._word)),

    // A function can have many names, or none, and then it is called where it is
    function_definition: $ =>
      prec.right(
        1,
        choice(
          seq($._names_of_function, field("body", choice($._closed, $.redirected_statement))),
          seq(
            choice("function", seq(optional("function"), "(", ")")),
            field("body", $.compound_statement),
            repeat(choice(field("argument", $._word), field("redirect", $._redirect))),
          ),
        ),
      ),

    _open_function: $ => seq($._names_of_function, $._open_body),

    _names_of_function: $ =>
      prec.right(
        choice(
          seq("function", repeat1(field("name", $._name_of_function)), optional(seq("(", ")")), optional(";")),
          seq(field("name", $._left_word), "(", ")"),
        ),
      ),

    // Of zunit: @setup { … }
    test_definition: ($, original) =>
      choice(original, seq(choice("@setup", "@teardown"), field("body", $.compound_statement))),

    test_name: $ => repeat1($._name_of_function),

    // A word that a `{` comes after
    _name_of_function: $ => choice($._name_piece, alias($._name_concatenation, $.concatenation)),
    _name_concatenation: $ => prec.right(seq($._name_piece, repeat1(seq($._concat, $._name_piece)))),
    _name_piece: $ => choice($.word, alias($._braced_name, $.word), $._quoted, $._expansion),

    // Simple commands
    command_name: $ => $._left_word,

    declaration_command: $ =>
      seq(
        choice("declare", "export", "float", "integer", "local", "private", "readonly", "typeset"),
        repeat(choice($._word, $.variable_assignment, $._declared_name, field("redirect", $._redirect))),
      ),

    array: $ => seq(alias($._array_open, "("), repeat(choice($._word, $.array_entry)), ")"),

    array_entry: $ =>
      prec.right(
        seq(
          alias($._entry_open, "["),
          field("key", $._key),
          "]",
          alias(token.immediate(/\+?=/), "="),
          optional(seq($._concat, field("value", $._word))),
        ),
      ),

    file_redirect: $ =>
      seq(
        field("descriptor", optional($.file_descriptor)),
        choice(
          "<", ">", ">>", ">|", ">!", ">>|", ">>!", "<>", "<&", ">&", ">&|", ">&!", ">>&", ">>&|", ">>&!", "&>", "&>|",
          "&>!", "&>>", "&>>|", "&>>!",
        ),
        field("destination", $._word),
      ),

    // Tests
    _unary_word_test: $ =>
      prec(
        PREC.unary,
        seq(field("operator", alias(choice(...TESTS_OF_ONE), $.test_operator)), repeat($._word)),
      ),

    _extended_test: $ =>
      choice(
        $._left_word,
        alias($._unary_extended_test, $.unary_expression),
        alias($._not_extended_test, $.unary_expression),
        alias($._binary_extended_test, $.binary_expression),
        alias($._parenthesized_extended_test, $.parenthesized_expression),
      ),

    _unary_extended_test: $ =>
      prec(
        PREC.unary,
        seq(field("operator", alias(choice(...TESTS_OF_ONE), $.test_operator)), $._word, optional($._word)),
      ),

    _binary_extended_test: $ =>
      choice(
        prec(
          PREC.compare,
          seq(
            field("left", $._left_word),
            field("operator", choice("=", "==", "!=", "<", ">", alias(choice(...TESTS_OF_TWO), $.test_operator))),
            field("right", $._word),
          ),
        ),
        prec(PREC.compare, seq(field("left", $._left_word), field("operator", "=~"), field("right", $.regex))),
        binary(prec.left, PREC.and, $._extended_test, "&&", $._extended_test),
        binary(prec.left, PREC.or, $._extended_test, "||", $._extended_test),
      ),

    // Words
    // What a `(` starts is a subshell where a command is, and the brackets of a test at its left
    _left_word: $ => choice($._left_piece, alias($._left_concatenation, $.concatenation)),

    _left_concatenation: $ =>
      prec.right(seq($._left_piece, repeat1(seq($._concat, choice($._piece, alias($._hash_word, $.word)))))),

    _piece: $ => choice($._left_piece, $.extglob_pattern),

    _left_piece: $ =>
      choice(
        $.brace_expression,
        $.word,
        alias($._braced_word, $.word),
        alias($._range, $.word),
        $._quoted,
        $._expansion,
        $.process_substitution,
        alias($._dollar, $.word),
      ),

    // A `}` ends it, unless it is the one of a `{` of its own
    word: _ => /([^\s|&;()<>"'`$\\#{}]|\\[^\r\n])([^\s|&;()<>"'`$\\{}]|\\[^\r\n])*/,
    _hash_word: _ => token(prec(1, /#([^\s|&;()<>"'`$\\{}]|\\[^\r\n])*/)),

    // <1-9>
    _range: _ => token(prec(1, /<\d*-\d*>/)),

    // (a|b), and what says which files a glob is of: *(.N)
    extglob_pattern: $ => seq(alias($._group_open, "("), repeat($._group_piece), ")"),

    _group: $ => seq("(", repeat($._group_piece), ")"),

    _group_piece: $ =>
      choice(
        alias(token(prec(1, /([^()"'`$\\|]|\\(.|\r?\n))+/)), $.word),
        "|",
        $._group,
        $._quoted,
        $._expansion,
        alias($._dollar, $.word),
      ),

    process_substitution: $ => seq(choice("<(", ">(", "=("), optional($._statements), ")"),

    string: $ =>
      seq(
        choice('"', '$"'),
        repeat(choice($.string_content, $.escape_sequence, $._string_expansion, alias($._string_dollar, $.string_content))),
        token.immediate('"'),
      ),

    heredoc_content: $ => repeat1(choice($._heredoc_text, $._string_expansion)),

    // Expansions
    _expansion: $ =>
      choice($.arithmetic_expansion, $.command_substitution, alias($._bare_expansion, $.expansion), $.simple_expansion),

    _string_expansion: $ =>
      choice($.arithmetic_expansion, $.command_substitution, alias($._quoted_expansion, $.expansion), $.simple_expansion),

    // $a, $+a[b] and $a:t
    simple_expansion: $ =>
      prec.right(
        seq(
          "$",
          repeat(field("operator", $._prefix)),
          choice($._name_here, $._special_name, alias($._simple_subscript, $.subscript)),
          repeat(alias($._variable_modifier, $.expansion_modifier)),
        ),
      ),

    _simple_subscript: $ => prec.right(seq(field("name", choice($._name_here, $._special_name)), repeat1($._index))),

    _name_here: $ => alias(token.immediate(prec(1, /[a-zA-Z_]\w*|\d+/)), $.variable_name),

    // Here a `$` can start another expansion
    _sign: $ =>
      alias(
        choice(...["*", "@", "?", "!", "#", "-"].map(it => token.immediate(prec(1, it))), "$"),
        $.special_variable_name,
      ),

    _prefix: $ => choice(alias($._length_sign, "#"), immediate("#", "+", "^^", "^", "==", "=", "~~", "~")),

    ...expansion_rules("bare", {
      text: /([^{}"'`$\\]|\\(.|\r?\n))+/,
      line: ($, piece) => [seq(token.immediate("{"), repeat($[piece]), token.immediate("}"))],
      pieces: $ => choice($._expansion, $._quoted_here),
    }),

    ...expansion_rules("quoted", {
      text: /([^}"`$\\]|\\(.|\r?\n))+/,
      line: _ => [],
      pieces: $ => choice($._string_expansion, $.string, $.ansi_c_string),
    }),

    _quoted_here: $ => choice($.ansi_c_string, $.string, alias(token.immediate(/'[^']*'/), $.raw_string)),

    // ${a:|b} and ${a:^b}
    _zip: $ => seq(field("operator", immediate(":|", ":*", ":^^", ":^")), $._expanded_name),

    _expansion_modifier: $ =>
      alias(token.immediate(prec(1, /:(F:\d+:|W:[^:}]*:|[fw]:|[fw])?([aAcelPqQrux&]|[ht]\d*)/)), $.expansion_modifier),

    _substitution_start: _ => token.immediate(prec(1, /:(F:\d+:|[fw]:|[fw])?g?s[^\s\w]/)),

    // $a[1,-1], and what isn't arithmetic: $a[(r)b*]
    _index: $ =>
      choice(
        seq(alias($._index_open, "["), field("index", $._arithmetic), "]"),
        seq(alias($._key_open, "["), optional(field("index", $._key)), "]"),
      ),

    _key: $ => choice($._key_piece, alias($._key_concatenation, $.concatenation)),
    _key_concatenation: $ => seq($._key_piece, repeat1($._key_piece)),

    _key_piece: $ =>
      choice(
        alias(token.immediate(/([^\[\]"'`$\\]|\\(.|\r?\n))+/), $.word),
        alias($._key_group, $.word),
        $._quoted_here,
        $._expansion,
        alias($._dollar, $.word),
      ),

    _key_group: $ => seq(token.immediate("["), repeat($._key_piece), token.immediate("]")),

    // Arithmetic
    // `(( # ))` is how many arguments there are
    _arithmetic: ($, original) =>
      choice(original, $.arithmetic_call, alias(choice(prec(20, "#"), "?"), $.special_variable_name)),

    arithmetic_call: $ =>
      seq(field("name", $._name), token.immediate("("), optional(field("argument", $._arithmetic)), ")"),

    // 0x1f, 16#1f, 1_000, 1.5e3, and ##a, the code of a letter
    number: _ => /0[xX][0-9a-fA-F_]*|\d[\d_]*(#\w*|(\.\d*)?([eE][-+]?\d+)?)|\.\d+([eE][-+]?\d+)?|##(\\?[^\s\\])/,

    // `#a` is the code of the first letter of `$a`, and `[#16]` how to write the number
    unary_expression: $ =>
      prec(
        PREC.unary,
        seq(field("operator", choice("!", "~", "-", "+", "++", "--", "#", /\[#+\d*(_\d*)?\]/)), $._arithmetic),
      ),

    binary_expression: $ =>
      choice(
        ...ARITHMETIC_OF_ZSH.map(([associate, precedence, operator]) =>
          binary(associate, precedence, $._arithmetic, operator, $._arithmetic),
        ),
      ),
  },
});
