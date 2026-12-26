// https://github.com/purescript/purescript/blob/master/src/Language/PureScript/CST/Parser.y

module.exports = grammar(upstream, {
  name: "purescript",

  conflicts: ($, original) =>
    original.filter(rules => rules[0].name !== "exp_ticked").concat([
      [$.exp_name, $.pat_as],
    [$.record_literal, $.pat_fields],
    [$._field_name, $.record_field],
    [$.field_wildcard, $.pat_wildcard],
    ]),

  rules: {
    // The scanner reads every `@`
    pat_as: $ => seq(field("var", $.variable), "@", field("pat", $._apat)),

    // Any but `<-`, which says that what was read is a pattern: { a, b } <- c
    _operator: _ => {
      const other = ":!#$%&*+./=>?@\\\\^|~";
      const any = `(?:[<${other}-]|\\p{S})`;

      return new RegExp(`(?:[${other}-]|\\p{S})${any}*|<|<(?:[<${other}]|\\p{S})${any}*|<-${any}+`, "u");
    },

    field_wildcard: $ => $.wildcard,
    record_field: $ =>
      choice(
        alias($.variable, $.field_pun),
        seq($._field_name, ":", choice($.field_wildcard, alias($._exp, $.field_value))),
      ),
    record_literal: $ => seq("{", optional(seq($.record_field, repeat(seq($.comma, $.record_field)))), "}"),

    decl_data: $ =>
      seq(
        optional(alias($._data_type_signature, $.type_signature)),
        "data",
        $._simpletype,
        "=",
        $.data_constructor,
        repeat(seq("|", $.data_constructor)),
      ),
    data_constructor: $ => seq($.constructor, repeat($._type)),

    // a { b = c, d { e = f } }
    record_update: $ => seq($._record_update_lhs, $.record_updates),
    record_updates: $ =>
      seq("{", optional(seq($.record_field_update, repeat(seq($.comma, $.record_field_update)))), "}"),
    record_field_update: $ =>
      seq($._field_name, choice(seq("=", choice($.wildcard, $._exp)), $.record_updates)),

    // The next tick closes it: a `b` c, and never a ``b`` c
    exp_ticked: $ => seq("`", $._ticked, "`"),
    _ticked: $ =>
      choice(
        $._aexp_projection,
        alias($._ticked_apply, $.exp_apply),
        alias($._ticked_infix, $.exp_infix),
      ),
    _ticked_apply: $ => seq($._aexp_projection, repeat1($._aexp_projection)),
    _ticked_infix: $ => prec.left(seq($._ticked, $._operator_or_minus, $._ticked)),

    // Each guard has its own `where`
    guard_equation: $ => seq($.guards, "=", $._exp, optional(seq($.where, $.declarations))),
    gdpat: $ => seq($.guards, $._arrow, $._exp, optional(seq($.where, $.declarations))),
    _funrhs: $ =>
      choice(
        seq("=", field("rhs", $._exp), optional(seq($.where, $.declarations))),
        $._fun_guards,
      ),
    _alt_variants: $ =>
      choice(
        seq($._arrow, field("exp", $._exp), optional(seq($.where, $.declarations))),
        repeat1($.gdpat),
      ),
    alt: $ => seq(field("pat", $._pat), repeat(seq($.comma, field("pat", $._pat))), $._alt_variants),

    // Without the pattern synonyms, which are of Haskell
    _topdecl: ($, original) =>
      choice(...original.members.filter(one => !(one.type === "ALIAS" && one.value === "pattern_synonym"))),
  },
});
