// https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html

// `$`, `@`, `&` and `%` are text unless a `{` follows them.
const SIGN = "[$@&%]+[^\\s\\\\$@&%{]";
const CHARACTER = `([^\\s\\\\$@&%]|${SIGN})`;
const TEXT = new RegExp(`([^\\s\\\\$@&%#]|${SIGN})${CHARACTER}*( ${CHARACTER}+)*`);

const KEY = `([^\\s\\\\$@&%\\[\\]]|[$@&%]+[^\\s\\\\$@&%{\\[\\]])+`;
const NAME = "[^\\s!-/:-@\\[-^`{-~]+(-+[^\\s!-/:-@\\[-^`{-~]+)*";
const PYTHON = /([^\s()\[\]{}'"$@&%]|[@&%]+[^\s()\[\]{}'"$@&%])+/;
const PYTHON_STRING = /"([^"\\\r\n]|\\[^\r\n])*"|'([^'\\\r\n]|\\[^\r\n])*'/;

const spaced = (words) => new RegExp(`${words}( ${words})*`);

// A cell of the line, which can go on after a `...`
const cell = ($, rule) => seq(repeat($.ellipses), $._separator, rule);

const section = ($, name, line) =>
  seq(alias(name, $.section_header), optional($.arguments), $._newline, repeat(line));

const header = (name) => token(prec(1, new RegExp(`\\*+ ?${name}s?( ?\\*+)?`, "i")));

module.exports = grammar({
  name: "robot",

  externals: $ => [
    $._newline,
    $._end,
    $._separator,
    $._before_else,
    $.ellipses,
    $._setting_open,
    $._item_open,
    $._text_sign,
  ],

  extras: $ => [/\s/, $.comment],

  conflicts: $ => [],

  rules: {
    source_file: $ =>
      seq(
        repeat($._free_line),
        repeat(
          choice(
            $.comments_section,
            $.keywords_section,
            $.settings_section,
            $.test_cases_section,
            $.variables_section,
          ),
        ),
      ),

    // Sections
    comments_section: $ => section($, header("comment"), $._free_line),

    _free_line: $ => seq(alias(/[^\s*#][^\r\n]*/, $.comment), $._newline),

    settings_section: $ => section($, header("setting"), $.setting_statement),

    setting_statement: $ =>
      seq(field("name", alias($._text, $.setting_name)), optional($.arguments), $._newline),

    variables_section: $ => section($, header("variable"), $.variable_definition),

    variable_definition: $ =>
      seq(field("name", $._variable), optional("="), optional($.arguments), $._newline),

    keywords_section: $ => section($, header("(user )?keyword"), $.keyword_definition),

    keyword_definition: $ =>
      seq(
        field("name", alias($._cell, $.name)),
        optional(cell($, $._statement)),
        $._newline,
        choice($.body, $._end),
      ),

    test_cases_section: $ => section($, header("(test case|task)"), $.test_case_definition),

    // What follows the name in its line are the arguments of the template.
    test_case_definition: $ =>
      seq(
        field("name", alias($._cell, $.name)),
        optional(choice($.arguments, seq($._separator, $.setting))),
        $._newline,
        choice($.body, $._end),
      ),

    // Statements
    body: $ => seq(repeat1(seq($._statement, $._newline)), $._end),

    block: $ => repeat1(seq($._statement, $._newline)),

    _statement: $ =>
      choice(
        $._simple_statement,
        $.for_statement,
        $.group_statement,
        $.if_statement,
        $.inline_if_statement,
        $.setting,
        $.try_statement,
        $.while_statement,
      ),

    _simple_statement: $ =>
      choice(
        $.break_statement,
        $.continue_statement,
        $.keyword_invocation,
        $.return_statement,
        $.var_statement,
        $.variable_assignment,
      ),

    setting: $ =>
      seq(
        alias($._setting_open, "["),
        field("name", alias($._setting_words, $.setting_name)),
        "]",
        optional($.arguments),
      ),

    _setting_words: _ => spaced("[^\\s\\[\\]]+"),

    keyword_invocation: $ => seq($.keyword, optional($.arguments)),

    // A cell with only a variable is where the value goes, and not a keyword.
    keyword: $ =>
      choice(
        seq(choice($.text_chunk, $._part), repeat($._any_part)),
        seq($._variable, repeat1($._any_part)),
      ),

    variable_assignment: $ =>
      seq(
        field("left", $._variable),
        repeat(cell($, field("left", $._variable))),
        optional("="),
        optional(cell($, field("right", choice($.inline_if_statement, $.keyword_invocation)))),
      ),

    var_statement: $ =>
      seq("VAR", cell($, field("name", $._variable)), optional("="), optional($.arguments)),

    return_statement: $ => seq("RETURN", optional($.arguments)),

    break_statement: _ => "BREAK",

    continue_statement: _ => "CONTINUE",

    if_statement: $ =>
      seq(
        "IF",
        cell($, field("condition", $.argument)),
        $._newline,
        optional($.block),
        repeat($.elseif_statement),
        optional($.else_statement),
        "END",
      ),

    elseif_statement: $ =>
      seq("ELSE IF", cell($, field("condition", $.argument)), $._newline, optional($.block)),

    else_statement: $ => seq("ELSE", $._newline, optional($.block)),

    inline_if_statement: $ =>
      prec.right(
        seq(
          "IF",
          cell($, field("condition", $.argument)),
          cell($, $._simple_statement),
          repeat(seq($._before_else, alias($._inline_elseif, $.elseif_statement))),
          optional(seq($._before_else, alias($._inline_else, $.else_statement))),
        ),
      ),

    _inline_elseif: $ =>
      seq("ELSE IF", cell($, field("condition", $.argument)), cell($, $._simple_statement)),

    _inline_else: $ => seq("ELSE", cell($, $._simple_statement)),

    try_statement: $ =>
      seq(
        "TRY",
        $._newline,
        optional($.block),
        repeat($.except_statement),
        optional($.else_statement),
        optional($.finally_statement),
        "END",
      ),

    except_statement: $ =>
      seq(
        "EXCEPT",
        optional(alias($._except_arguments, $.arguments)),
        $._newline,
        optional($.block),
      ),

    finally_statement: $ => seq("FINALLY", $._newline, optional($.block)),

    while_statement: $ =>
      seq("WHILE", optional($.arguments), $._newline, optional($.block), "END"),

    group_statement: $ =>
      seq("GROUP", optional($.arguments), $._newline, optional($.block), "END"),

    for_statement: $ =>
      seq(
        "FOR",
        repeat1(cell($, field("left", $._variable))),
        cell($, choice("IN", "IN ENUMERATE", "IN RANGE", "IN ZIP")),
        optional(field("right", $.arguments)),
        $._newline,
        optional($.block),
        "END",
      ),

    // Cells
    arguments: $ => repeat1(choice($.ellipses, seq($._separator, $.argument))),

    _except_arguments: $ =>
      repeat1(choice($.ellipses, seq($._separator, choice("AS", $.argument)))),

    argument: $ => $._cell,

    _cell: $ => repeat1($._any_part),

    _any_part: $ => choice($.text_chunk, $._part, $._variable),

    _part: $ => choice($.escape_sequence, $.inline_python_expression),

    text_chunk: $ => prec.right(repeat1(choice($._text, $._text_sign, $._sign))),

    _text: _ => TEXT,

    _sign: _ => /[$@&%]/,

    escape_sequence: _ =>
      /\\(x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[^\s])?/,

    // Variables
    _variable: $ =>
      choice(
        $.dictionary_variable,
        $.environment_variable,
        $.list_variable,
        $.scalar_variable,
      ),

    scalar_variable: $ => seq("${", optional($._inside), "}", repeat($._item)),

    list_variable: $ => seq("@{", optional($._inside), "}", repeat($._item)),

    dictionary_variable: $ => seq("&{", optional($._inside), "}", repeat($._item)),

    environment_variable: $ =>
      seq("%{", $.variable_name, optional(seq("=", alias(/[^{}\r\n]+/, $.text_chunk))), "}"),

    _inside: $ =>
      choice(
        alias(choice("/", ":"), $.variable_name),
        seq(
          $._operand,
          repeat(choice($._operand, "/")),
          optional(seq(":", choice($.pattern, $._type))),
        ),
      ),

    _operand: $ =>
      choice(
        ",",
        $.brackets,
        $.escape_sequence,
        $.number,
        $.python_string,
        $.variable_name,
        $.operator,
        $._variable,
        seq(".", optional($.attribute)),
      ),

    number: _ => /-?\d+(\.\d+)?([eE][+-]?\d+)?|0[xX][0-9a-fA-F]+|0[bB][01]+|0[oO][0-7]+/,

    variable_name: _ => spaced(NAME),

    attribute: _ => token.immediate(prec(1, new RegExp(NAME))),

    brackets: $ =>
      choice(
        seq("(", repeat($._in_brackets), ")"),
        seq("[", repeat($._in_brackets), "]"),
        seq("{", repeat($._in_brackets), "}"),
      ),

    _in_brackets: $ => choice($._operand, "/", ":"),

    operator: _ => /[!"#%&'*+\-;<=>?@^`|~$]/,

    _type: $ => seq($.type, optional(seq(":", alias(/[^\s{}][^{}\r\n]*/, $.pattern)))),

    type: _ => /[A-Za-z_][^:{}\r\n]*/,

    pattern: _ =>
      token.immediate(/([^\s{}\\]|\\[^\r\n]|\{[^{}\r\n]*\})([^{}\\\r\n]|\\[^\r\n]|\{[^{}\r\n]*\})*/),

    // `${a}[b]`
    _item: $ => seq(alias($._item_open, "["), repeat($._key), "]"),

    _key: $ =>
      choice(
        $.escape_sequence,
        $.variable_key,
        $._variable,
        seq("[", repeat($._key), "]"),
      ),

    variable_key: $ => prec.right(repeat1(choice(spaced(KEY), $._sign))),

    // Python
    inline_python_expression: $ =>
      seq(choice("${{", "@{{", "&{{"), optional($.python_expression), "}}"),

    // Its nodes are only what isn't Python: the `$` of `$a`, and the `${` and the `}` of `${a}`.
    python_expression: $ => repeat1($._python),

    _python: $ =>
      choice(
        "$",
        PYTHON_STRING,
        PYTHON,
        /[@&%]/,
        seq(choice("${", "@{", "&{", "%{"), /[^{}\r\n]+/, "}"),
        seq(/\(/, repeat($._python), /\)/),
        seq(/\[/, repeat($._python), /\]/),
        seq(/\{/, repeat($._python), /\}/),
      ),

    python_string: _ => PYTHON_STRING,

    comment: _ => /#[^\r\n]*/,
  },
});
