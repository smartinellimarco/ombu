// https://github.com/simonask/werk/tree/main/werk-parser
//
// Every statement starts with its keyword, so the line breaks between them say nothing.

const list = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

const call = (keyword, argument) => seq(field("name", keyword), field("argument", argument));

const body = ($, statement) => seq("{", repeat(seq(statement, optional(";"))), "}");

const inQuotes = ($, ...parts) =>
  seq(
    '"',
    repeat(choice($.escape_sequence, $.stem, $.interpolation, $.path_interpolation, ...parts)),
    token.immediate('"'),
  );

const interpolated = $ => [
  optional(choice(alias($._immediate_identifier, $.identifier), $.stem, $.capture)),
  optional(
    seq(
      token.immediate("["),
      field("index", choice(alias($._immediate_identifier, $.identifier), alias($.capture, $.number))),
      token.immediate("]"),
    ),
  ),
  optional($.join),
  optional(seq(token.immediate(":"), optional(seq($._change, repeat(seq(token.immediate(","), $._change)))))),
];

const EXTENSION = /\.[\p{L}\p{N}.\-_ ]+/;

module.exports = grammar({
  name: "werk",

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => repeat(seq($._statement, optional(";"))),

    _statement: $ =>
      choice(
        $.let_statement,
        $.config_statement,
        $.default_statement,
        $.include_statement,
        $.build_recipe,
        $.task_recipe,
      ),

    let_statement: $ => seq("let", field("name", $.identifier), "=", field("value", $._chain)),
    config_statement: $ => seq("config", field("name", $.identifier), "=", field("value", $._chain)),
    default_statement: $ => seq("default", field("name", $.identifier), "=", field("value", $._chain)),
    include_statement: $ => seq("include", $._chain),

    // build "%.o" { … }
    build_recipe: $ => seq("build", field("name", $.pattern), field("body", $.recipe)),

    // task a { … }
    task_recipe: $ => seq("task", field("name", $.identifier), field("body", $.recipe)),

    recipe: $ =>
      body(
        $,
        choice(
          $.let_statement,
          $.build_statement,
          $.capture_statement,
          $.depfile_statement,
          $.env_statement,
          $.env_remove_statement,
          $.from_statement,
          $.message,
          $.run_statement,
          $.spawn_statement,
        ),
      ),

    from_statement: $ => seq("from", $._chain),
    build_statement: $ => seq("build", $._chain),
    depfile_statement: $ => seq("depfile", $._chain),
    capture_statement: _ => choice("capture", "no-capture"),
    env_statement: $ => seq("env", field("name", $.string), "=", field("value", $._chain)),
    env_remove_statement: $ => seq("env-remove", $.string),
    message: $ => call(choice("error", "info", "warn"), $._chain),

    run_statement: $ => seq("run", choice($.command, $.run_block, $.run_list, $._run)),
    run_block: $ => body($, choice($.command, $.run_block, $.run_list, $._run)),
    run_list: $ => seq("[", list(choice($.command, $.run_block, $.run_list, $._run)), "]"),
    _run: $ =>
      choice(
        $.copy_statement,
        $.delete_statement,
        $.env_statement,
        $.env_remove_statement,
        $.message,
        $.shell_statement,
        $.spawn_statement,
        $.touch_statement,
        $.write_statement,
      ),

    shell_statement: $ => seq("shell", $.command),
    spawn_statement: $ => seq("spawn", $.command),
    copy_statement: $ => seq("copy", field("from", $._chain), "to", field("to", $._chain)),
    write_statement: $ => seq("write", field("value", $._chain), "to", field("to", $._chain)),
    delete_statement: $ => seq("delete", $._chain),
    touch_statement: $ => seq("touch", $._chain),

    // glob "*.c" | map "{:.c=.o}"
    _chain: $ => choice($._expression, $.pipe),
    pipe: $ => seq(field("left", $._chain), "|", field("right", $._operation)),

    _operation: $ =>
      choice(
        $.string,
        $.parenthesized_expression,
        alias(choice("dedup", "first", "flatten", "last", "len", "lines", "tail"), $.operation),
        alias($._operation_with_argument, $.call),
        $.match,
      ),

    _operation_with_argument: $ =>
      choice(
        call(choice("assert-eq", "map"), $._expression),
        call(choice("error", "info", "join", "warn"), $.string),
        call(choice("assert-match", "discard", "filter", "split"), $.pattern),
      ),

    match: $ =>
      seq(
        field("name", choice("filter-match", "match")),
        field("body", choice(alias($._short_arm, $.match_arm), $.match_block)),
      ),
    _short_arm: $ => seq(field("pattern", $.pattern), "=>", field("value", $.string)),
    match_block: $ => body($, $.match_arm),
    match_arm: $ => seq(field("pattern", $.pattern), "=>", field("value", $._chain)),

    _expression: $ =>
      choice($.identifier, $.boolean, $.number, $.string, $.list, $.call, $.index, $.parenthesized_expression),

    call: $ =>
      choice(call(choice("env", "error", "glob", "read", "which"), $.string), call("shell", $.command)),

    list: $ => seq("[", list($._chain), "]"),
    index: $ => seq(field("value", $._expression), token.immediate("["), field("index", $._chain), "]"),
    parenthesized_expression: $ => seq("(", $._chain, ")"),

    identifier: _ => /\p{XID_Start}[\p{XID_Continue}-]*/,
    boolean: _ => choice("false", "true"),
    number: _ => /-?\d+(\.\d+)?/,

    string: $ => inQuotes($, $._text),
    _text: _ => token.immediate(prec(1, /[^\\{}<>%"]+/)),

    // What a recipe runs
    command: $ => inQuotes($, $._text),

    // "%.(c|cpp)"
    pattern: $ => inQuotes($, $._text_of_pattern, $.one_of),
    _text_of_pattern: _ => token.immediate(prec(1, /[^\\{}<>%"()]+/)),
    one_of: $ =>
      seq(
        token.immediate("("),
        alias($._option, $.option),
        repeat(seq(token.immediate("|"), alias($._option, $.option))),
        token.immediate(")"),
      ),
    _option: _ => token.immediate(/[^|()"\\]+/),

    stem: _ => token.immediate("%"),
    escape_sequence: _ => token.immediate(/\\(\s+|[^\s])/),

    // "{a,*:.c=.o}", and with the path of the system "<a*>"
    interpolation: $ => seq(token.immediate("{"), ...interpolated($), token.immediate("}")),
    path_interpolation: $ => seq(token.immediate("<"), ...interpolated($), token.immediate(">")),

    _immediate_identifier: _ => token.immediate(/\p{XID_Start}[\p{XID_Continue}-]*/),
    capture: _ => token.immediate(/-?\d+/),
    join: _ => token.immediate(/[+,.|\/\\:; ]*\*/),

    _change: $ => choice(alias($._immediate_identifier, $.modifier), $.extension_change, $.replacement),
    extension_change: $ =>
      seq(
        alias(token.immediate(EXTENSION), $.extension),
        token.immediate("="),
        alias(token.immediate(EXTENSION), $.extension),
      ),
    // s/_/-/
    replacement: $ =>
      seq(
        token.immediate("s/"),
        alias(token.immediate(/[^\/]+/), $.regex),
        token.immediate("/"),
        optional(alias(token.immediate(/[^\/]+/), $.text)),
        token.immediate("/"),
      ),

    comment: _ => /#[^\n]*/,
  },
});
