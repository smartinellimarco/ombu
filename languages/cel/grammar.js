// https://github.com/google/cel-spec/blob/master/doc/langdef.md
// https://github.com/google/cel-spec/wiki/proposal-246

const quoted = ($, open, quote, inside) =>
  seq(
    open,
    repeat(choice(token.immediate(prec(1, inside)), $.escape_sequence)),
    token.immediate(prec(quote.length, quote)),
  );

// With an `r` a backslash is only a character
const string = ($, quote, inside, raw) =>
  choice(quoted($, quote, quote, inside), token(seq(/[rR]/, quote, raw, quote)));

const bytes = ($, quote, inside, raw) =>
  choice(
    quoted($, token(seq(/[bB]/, quote)), quote, inside),
    token(seq(/[bB][rR]|[rR][bB]/, quote, raw, quote)),
  );

const DOUBLE = ['"', /[^"\\\r\n]+/, /[^"\r\n]*/];
const SINGLE = ["'", /[^'\\\r\n]+/, /[^'\r\n]*/];
const LONG_DOUBLE = ['"""', /[^"\\]+|""?/, /([^"]|""?[^"])*/];
const LONG_SINGLE = ["'''", /[^'\\]+|''?/, /([^']|''?[^'])*/];

const PREC = { select: 8, primary: 9 };

module.exports = grammar(upstream, {
  name: "cel",

  rules: {
    // `a.?b`, `a[?0]` and `{?a: b}` are of what may be missing
    select_expression: $ =>
      prec(PREC.select, seq(field("operand", $._expression), choice(".", ".?"), field("member", $._name))),
    member_call_expression: $ =>
      prec(
        PREC.primary,
        seq(
          field("operand", $._expression),
          choice(".", ".?"),
          field("function", $._name),
          field("arguments", $.arguments),
        ),
      ),
    index_expression: $ =>
      prec(PREC.primary, seq(field("operand", $._expression), choice("[", "[?"), field("index", $._expression), "]")),
    _name: $ => choice($.identifier, $.reserved_keyword),
    field_initializer: (_, original) => seq(optional("?"), original),
    map_entry: (_, original) => seq(optional("?"), original),

    double_quote_string_literal: $ => string($, ...DOUBLE),
    single_quoted_string_literal: $ => string($, ...SINGLE),
    triple_double_quote_string_literal: $ => string($, ...LONG_DOUBLE),
    triple_single_quoted_string_literal: $ => string($, ...LONG_SINGLE),

    bytes_double_quote_literal: $ => bytes($, ...DOUBLE),
    bytes_single_quoted_literal: $ => bytes($, ...SINGLE),
    bytes_triple_double_quote_literal: $ => bytes($, ...LONG_DOUBLE),
    bytes_triple_single_quoted_literal: $ => bytes($, ...LONG_SINGLE),

    escape_sequence: _ =>
      token.immediate(/\\([xX][0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[0-3][0-7][0-7]|[^\r\n])/),
  },
});
