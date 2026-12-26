// https://docs.python.org/3/library/configparser.html#supported-ini-file-structure and
// https://www.freedesktop.org/software/systemd/man/latest/systemd.syntax.html
//
// The scanner says where a setting starts and ends, since only the lines below say whether its value goes on.

const ini = {
  externals: $ => [$._setting, $._setting_with_colon, $._line, $._goes_on, $._end],

  extras: $ => [$.comment, /\s/],

  rules: {
    document: $ => seq(repeat($.setting), repeat($.section)),

    section: $ => prec.left(seq($.section_name, repeat($.setting))),

    section_name: $ => seq("[", alias(/[^\[\]\r\n]+/, $.text), "]", $._end),

    setting: $ => seq(
      choice(
        seq(
          $._setting,
          alias(/[^;#=\s\[][^;#=\s]*([ \t]+[^;#=\s]+)*/, $.setting_name),
          optional(seq("=", optional($._value))),
        ),
        seq(
          $._setting_with_colon,
          alias(/[^;#=:\s\[][^;#=:\s]*([ \t]+[^;#=:\s]+)*/, $.setting_name),
          ":",
          optional($._value),
        ),
      ),
      $._end,
    ),

    _value: $ => seq(optional($._goes_on), $.setting_value),

    setting_value: $ => seq($._line, repeat(seq($._goes_on, $._line))),

    comment: $ => seq(/[;#]/, alias(token.immediate(/[^\r\n]*/), $.text)),
  },
};
