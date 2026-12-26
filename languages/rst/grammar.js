module.exports = grammar(upstream, {
  name: "rst",

  externals: ($, original) =>
    original.concat([
      $._classifier_mark,
      $._setting_mark_end,
      $._option_name,
      $._option_argument,
      $._option_group_end,
      $._table_top,
      $._table_header_end,
      $._table_border_start,
      $._table_border,
      $._table_row_start,
      $._table_row_continues,
      $._table_cell_mark,
      $._table_cell_start,
    ]),

  rules: {
    _body_element: ($, original) => choice(original, $.option_list, $.table),

    // The last line can be the `::` alone
    paragraph: ($) =>
      seq($._paragraph_line, repeat(choice($._paragraph_line, seq($._literal_block, $._newline)))),

    target: ($) =>
      seq(
        alias($._explicit_markup_start, ".."),
        field("name", alias($._target_name, $.name)),
        field("link", optional(alias($._link_lines, $.link))),
        $._dedent,
      ),

    _link_lines: (_) => repeat1(/\S(.*\S)?/),

    // Only what has a definition below has classifiers
    _classifiers: ($) =>
      repeat1(seq(alias($._classifier_mark, ":"), alias(repeat1($._inline_markup), $.classifier))),

    _directive_body: ($) =>
      choice(
        seq(
          optional(alias($._text_line, $.arguments)),
          optional(alias($._settings, $.options)),
          $._blankline,
          alias($._indented_text_block, $.content),
        ),
        seq(
          choice(
            alias($._text_line, $.arguments),
            alias($._settings, $.options),
            seq(alias($._text_line, $.arguments), alias($._settings, $.options)),
          ),
          $._dedent,
        ),
        seq(
          $._newline,
          choice(
            seq(alias($._settings, $.options), $._dedent),
            alias($._indented_text_block, $.content),
            seq(alias($._settings, $.options), $._blankline, alias($._indented_text_block, $.content)),
          ),
        ),
        // The arguments of more than one line are arguments and content
        seq(alias($._text_line, $.arguments), alias($._indented_text_block, $.content)),
      ),

    // The options of a directive are fields that end at a blank line
    _settings: ($) => repeat1(alias($._setting, $.field)),

    _setting: ($) =>
      seq(
        alias($._field_mark, ":"),
        alias(repeat1($._inline_markup), $.field_name),
        alias($._setting_mark_end, ":"),
        choice(alias($.body, $.field_body), $._dedent),
      ),

    // -a            what it does
    // -b, --long=c  what it does
    option_list: ($) => repeat1(alias($._option_list_item, $.list_item)),

    _option_list_item: ($) => seq($.option_group, choice($.body, $._dedent)),

    option_group: ($) => seq($.option, repeat(seq(",", $.option)), $._option_group_end),

    option: ($) =>
      seq(alias($._option_name, $.name), optional(seq(optional("="), alias($._option_argument, $.argument)))),

    // +---+---+  ===  ===
    // | a | b |  a    b
    // +===+===+  ===  ===
    // | c | d |  c    d
    // +---+---+  ===  ===
    table: ($) =>
      seq(
        alias($._table_top, "border"),
        $._newline,
        optional(seq(alias($._table_rows, $.header), $._table_header_end, $._table_border_line)),
        optional($._table_rows),
      ),

    _table_rows: ($) => repeat1(choice($.row, seq($._table_border_start, $._table_border_line))),

    _table_border_line: ($) => seq(alias($._table_border, "border"), $._newline),

    row: ($) => seq($._table_row_start, $._table_line, repeat(seq($._table_row_continues, $._table_line))),

    _table_line: ($) =>
      seq(
        repeat(choice(alias($._table_cell_mark, "|"), alias($._table_border, "border"), $.cell)),
        $._newline,
      ),

    cell: ($) => prec.right(seq(optional($._table_cell_start), repeat1($._inline_markup))),
  },
});
