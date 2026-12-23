const operators = [
  "||",
  "&&",
  choice("==", "!=", "=", "<>"),
  choice("<", ">", ">=", "<="),
  choice("+", "-"),
  choice("*", "/", "%", "//"),
  choice("|", "!"),
  choice("^", "~"),
  "&",
  choice("<<", ">>"),
];

const binary = (side, operator) =>
  choice(
    ...operators.map((choices, level) =>
      prec.left(level, seq(field("left", side), field("operator", operator(choices)), field("right", side))),
    ),
  );

module.exports = grammar(upstream, {
  name: "m68k",

  conflicts: ($, original) =>
    original.concat([
      [$._primary, $.indirect_address],
      [$._primary, $.indirect_address_predec],
      [$._primary, $.offset_address],
      [$._primary, $.offset_address_idx],
      [$._identifier, $.call],
      [$._else_mnemonic, $._else_if_mnemonic],
      [$._directive_mnemonic_noop, $._directive_mnemonic_op],
      [$.else_clause],
      [$.else_if_clause],
    ]),

  rules: {
    _expression: $ => choice($._primary, $.binary_expression),

    _primary: $ =>
      choice(
        $._numeric_literal,
        $.string_literal,
        $.unary_expression,
        $.parenthesized_expression,
        $.call,
        $._identifier,
      ),

    // Spaces are of an expression only in brackets and in an `if`: elsewhere a comment starts there.
    _spaced: $ => choice($._primary, alias($._spaced_binary, $.binary_expression)),

    _spaced_binary: $ => binary($._spaced, choices => alias(token(seq(/[ \t]*/, choices, /[ \t]*/)), $.operator)),

    parenthesized_expression: $ =>
      choice(
        seq("(", optional($._ws), $._spaced, optional($._ws), ")"),
        seq("[", optional($._ws), $._spaced, optional($._ws), "]"),
      ),

    // `.5` is a local label.
    decimal_literal: _ => /\d+(\.\d+)?/,

    macro_arg: (_, original) => choice(original, "\\?"),

    // "it is \{size}"
    _string_escape_codes: ($, original) => choice(original, alias(/\$?\\\{[^}\n"]*\}/, $.macro_arg)),

    // Its message can be left out.
    _directive_mnemonic_noop: ($, original) => choice(original, alias(/[fF][aA][iI][lL]/, $.directive_mnemonic)),

    // `if bytes >= 4`
    _conditional_expression: $ =>
      seq(field("mnemonic", $._conditional_mnemonic_exp), $._ws, field("test", $._spaced)),

    conditional: $ =>
      seq(
        $._start_line,
        $._conditional_block_start,
        optional(seq(field("consequent", $.element_list), $._nl)),
        repeat($.else_if_clause),
        optional($.else_clause),
        $._conditional_block_end,
        optional($._end_line),
      ),

    else_if_clause: $ =>
      prec.dynamic(
        2,
        seq(
          $._start_line,
          $._else_if_mnemonic,
          $._ws,
          field("test", $._spaced),
          optional($._end_line),
          $._nl,
          optional(seq(field("body", $.element_list), $._nl)),
        ),
      ),

    _else_if_mnemonic: $ =>
      alias(
        choice("elif", "ELIF", "elsif", "ELSIF", /[eE][lL][sS][eE][iI][fF]/),
        $.control_mnemonic,
      ),

    // An `elseif` alone is an `else`.
    else_clause: $ =>
      prec.dynamic(
        1,
        seq(
          $._start_line,
          $._else_mnemonic,
          optional($._end_line),
          $._nl,
          optional(seq(field("body", $.element_list), $._nl)),
        ),
      ),

    symbol_assignment: ($, original) =>
      choice(
        original,
        prec(
          2,
          seq(
            choice($._label_definition, $._name),
            alias(":=", $.operator),
            optional($._ws),
            field("value", choice($._expression)),
            optional($._end_line),
          ),
        ),
      ),

    // `abs(first-last)`, the functions of AS
    call: $ =>
      prec.dynamic(
        -1,
        seq(field("function", $.symbol), "(", field("argument", $._spaced), repeat(seq($._sep, field("argument", $._spaced))), ")"),
      ),

    absolute_value: $ =>
      choice(
        seq(field("value", $._expression), ".", field("size", $._size)),
        seq("(", field("value", $._spaced), ").", field("size", $._size)),
      ),

    indirect_address: $ => prec.dynamic(2, seq("(", $._address, ")")),

    indirect_address_predec: $ => prec.dynamic(2, seq("-", "(", $._address, ")")),

    offset_address: $ =>
      choice(
        seq("(", field("offset", $._spaced), $._sep, $._address, ")"),
        seq(field("offset", $._expression), "(", $._address, ")"),
      ),

    offset_address_idx: $ =>
      choice(
        seq("(", field("offset", $._spaced), $._sep, $._address, $._sep, field("idx", $.idx), ")"),
        seq(optional(field("offset", $._expression)), "(", $._address, $._sep, field("idx", $.idx), ")"),
      ),
  },
});
