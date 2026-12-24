// inherits: _last_line
// https://epics-modules.github.io/sequencer/Reference.html
const separated = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar(upstream, {
  name: "snl",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    _c_code: $ =>
      choice(
        seq("%{", optional(alias(/([^}]|\}+[^}%])+/, $.c_code)), "}%"),
        seq("%%", optional(alias(token.immediate(/[^\n]+/), $.c_code)), "\n"),
      ),

    // One that others include has no `program`
    _top_level_item: $ => choice($.program, $._part),

    // What it includes can have the state sets
    program: $ =>
      prec.right(seq("program", field("name", $.identifier), optional($.program_param), repeat($._part))),

    _part: $ => choice($.initial_defn, $.entry, $.exit, $.state_set),

    // A name is a macro of the preprocessor
    program_param: $ => seq("(", choice($._string, $.identifier), ")"),

    _initial_defn_item: ($, original) => choice(original, $.macro_call),

    ss_defn: ($, original) => choice(original, $._preproc, $.foreign_declaration, $.macro_call),

    state_defn: ($, original) => choice(original, $._preproc, $.foreign_declaration, $.macro_call),

    _block_defn_item: ($, original) => choice(original, $.foreign_declaration),

    // PV(int, count, "{P}count", EvFlag)
    macro_call: $ =>
      prec.right(
        seq(
          field("function", $.identifier),
          "(",
          optional(separated(choice($._expr, $.type_expr))),
          ")",
          optional(";"),
        ),
      ),

    subscript: $ => seq("[", $._expr, "]"),

    _assigned: $ =>
      choice(repeat1(alias($._expanded_string_literal, $.string_literal)), $.identifier),

    assign: $ =>
      seq(
        "assign",
        $.identifier,
        optional($.subscript),
        optional(
          seq(optional("to"), choice($._assigned, seq("{", optional(separated($._assigned)), optional(","), "}"))),
        ),
        ";",
      ),

    // A macro can go without its `;`
    _statement_item: ($, original) => choice(original, $.empty_statement, prec(-1, $.call_expression)),

    empty_statement: _ => ";",
  },
});
