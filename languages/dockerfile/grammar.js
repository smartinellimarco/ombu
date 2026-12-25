const double = ($, start) =>
  seq(
    start,
    repeat(
      choice(
        token.immediate(prec(1, /[^"\n\\$]+/)),
        alias($.double_quoted_escape_sequence, $.escape_sequence),
        "\\",
        $._immediate_expansion,
      ),
    ),
    '"',
  );

const single = ($, start) =>
  seq(
    start,
    repeat(
      choice(token.immediate(prec(1, /[^'\n\\]+/)), alias($.single_quoted_escape_sequence, $.escape_sequence), "\\"),
    ),
    "'",
  );

// a"b c"'d'
const string = $ =>
  seq(
    choice($.double_quoted_string, $.single_quoted_string, $.unquoted_string),
    repeat(
      choice(
        alias($._immediate_double_quoted_string, $.double_quoted_string),
        alias($._immediate_single_quoted_string, $.single_quoted_string),
        $.unquoted_string,
      ),
    ),
  );

// The way of before `=`: the rest of the line is the value
const rest = $ =>
  repeat1(field("value", choice($.double_quoted_string, $.single_quoted_string, alias($._rest, $.unquoted_string))));

const key = $ =>
  choice(alias(/[-a-zA-Z0-9\._]+/, $.unquoted_string), $.double_quoted_string, $.single_quoted_string);

module.exports = grammar(upstream, {
  name: "dockerfile",

  // `# escape=` says which sign continues a line, and only the scanner can remember it. It also knows that
  // a comment after one doesn't end the instruction.
  externals: ($, original) => original.concat([$.line_continuation, $._escape_directive, $._skipped_newline, $._blank]),

  extras: ($, original) => original.concat([$._skipped_newline]),

  rules: {
    source_file: $ =>
      seq(
        optional(alias($._escape_directive, $.comment)),
        repeat(seq($._instruction, "\n")),
        optional($._instruction),
      ),

    label_instruction: $ =>
      seq(
        alias(/[lL][aA][bB][eE][lL]/, "LABEL"),
        choice(repeat1($.label_pair), alias($._spaced_label_pair, $.label_pair)),
      ),

    label_pair: $ => seq(field("key", key($)), token.immediate("="), field("value", string($))),

    env_pair: $ =>
      seq(field("name", $._env_key), token.immediate("="), optional(field("value", string($)))),

    double_quoted_string: $ => double($, '"'),
    single_quoted_string: $ => single($, "'"),

    _immediate_double_quoted_string: $ => double($, token.immediate('"')),

    _immediate_single_quoted_string: $ => single($, token.immediate("'")),

    // A `\` that continues no line is one of `C:\a`
    unquoted_string: $ =>
      prec.right(
        repeat1(choice(token.immediate(/[^\s"'\\$]+/), token.immediate(/\\[^\r\n]/), $._immediate_expansion)),
      ),

    _spaced_label_pair: $ => seq(field("key", key($)), rest($)),

    _spaced_env_pair: $ => seq(field("name", $._env_key), rest($)),

    _rest: $ =>
      prec.right(
        repeat1(choice(/[^\s"'\\$`#=][^\n"'\\$`]*/, "`", "\\", /\\[^\s]/, $.expansion, $._immediate_expansion)),
      ),

    // ARG A B=1
    arg_instruction: $ =>
      seq(
        alias(/[aA][rR][gG]/, "ARG"),
        repeat1(
          seq(
            field("name", alias(/[a-zA-Z0-9_]+/, $.unquoted_string)),
            optional(seq(token.immediate("="), optional(field("default", string($))))),
          ),
        ),
      ),

    // COPY ["a b", "c"]
    json_string: $ =>
      seq(
        '"',
        repeat(choice(token.immediate(prec(1, /[^"\\]+/)), alias($.json_escape_sequence, $.escape_sequence))),
        token.immediate('"'),
      ),

    add_instruction: ($, original) => choice(original, seq(alias(/[aA][dD][dD]/, "ADD"), repeat($.param), $.json_string_array)),

    copy_instruction: ($, original) =>
      choice(original, seq(alias(/[cC][oO][pP][yY]/, "COPY"), repeat($.param), $.json_string_array)),

    // COPY --link
    param: $ =>
      seq(
        "--",
        field("name", token.immediate(/[a-z][-a-z]*/)),
        optional(
          seq(
            token.immediate("="),
            field("value", repeat1(choice(token.immediate(/[^\s$]+/), $._immediate_expansion))),
          ),
        ),
      ),

    // --mount=type=bind,target=$HOME/a,readonly
    mount_param_param: $ =>
      seq(
        token.immediate(/[^\s=,]+/),
        optional(
          seq(token.immediate("="), repeat1(choice(token.immediate(/[^\s=,$]+/), $._immediate_expansion))),
        ),
      ),

    // A line that goes on can have nothing, and one that begins with `[` is a list only in the first
    shell_command: $ =>
      prec.right(
        seq(
          choice($.shell_fragment, $.line_continuation),
          repeat(choice($.line_continuation, alias($._continued_fragment, $.shell_fragment))),
        ),
      ),

    shell_fragment: $ =>
      prec.right(seq(choice($.heredoc_marker, $._shell_start, /\[[ \t]*([^"\s\]\\]|"\$)/), repeat($._shell_text))),

    _continued_fragment: $ => prec.right(seq(choice($.heredoc_marker, $._shell_start, "["), repeat($._shell_text))),

    _shell_start: _ => choice(/[^\\\[\n#\s<`-]/, "-", "<", "`", /\\[^\s]?/),

    // A `#` in the middle isn't a comment
    _shell_text: $ =>
      choice(
        $.heredoc_marker,
        $._blank,
        ...[/[^\\\n<`]+/, /<+/, "`", /\\[^\n]?/].map(text => token.immediate(prec(1, text))),
      ),
  },
});
