// https://www.pcre.org/current/doc/html/pcre2syntax.html
// https://www.regular-expressions.info/refflavors.html
//
// The dialects are one language. A pattern is a row, so what a string of another language holds is read
// too when it is only a piece, or when it has a value in the middle.
//
// A `[` in a class opens another in some dialects and is itself in others, and a `]` right after it closes
// only in JavaScript. The reading that leaves fewer brackets out of place wins.

const HEX = "[0-9a-fA-F]";

// The generator forgets the precedence of a hidden rule with only one thing in it, so these are over many

const opened = ($, open) => seq(open, repeat($._item), ")");
const classed = $ =>
  seq("[", optional("^"), choice(seq($._first, repeat($._class_item)), repeat1($._class_item)), "]");

module.exports = grammar({
  name: "regex",

  extras: _ => [],

  conflicts: $ => [
    [$._class_in_class, $._class_character],
    [$._empty_class, $._first],
    [$._item],
    [$._literal, $.count_quantifier],
  ],

  rules: {
    pattern: $ => seq(repeat(choice($._item, ")")), optional($._unclosed)),

    _item: $ =>
      choice(
        $._literal,
        $._quantifier,
        $._escape,
        $._group,
        $.any_character,
        $.boundary_assertion,
        $.character_class,
        $.comment,
        $.end_assertion,
        $.start_assertion,
        alias($._empty_class, $.character_class),
        prec.dynamic(-2, alias("]", $.pattern_character)),
        prec.dynamic(2, seq(alias($._empty_class, $.character_class), $._quantifier)),
        "|",
      ),

    _literal: $ => choice($._char, $._digit, ",", "-", "&&", "{", "}"),
    _char: _ => /[^\\^$.|?*+()\[\]{},0-9-]/,
    _digit: _ => /[0-9]/,

    any_character: _ => ".",
    start_assertion: _ => "^",
    end_assertion: _ => "$",

    // Of a pattern in many lines, and `(?#a)`
    comment: _ => token(choice(/#[ \t][^\n]*\n/, /\(\?#[^)]*\)/)),

    _quantifier: $ => choice("*", "+", "?", $.count_quantifier),
    count_quantifier: $ =>
      prec.dynamic(
        1,
        seq(
          "{",
          choice(
            seq($.decimal_digits, optional(seq(",", optional($.decimal_digits)))),
            seq(",", $.decimal_digits),
          ),
          "}",
        ),
      ),
    decimal_digits: $ => repeat1($._digit),

    // Classes

    character_class: $ => classed($),
    _class_in_class: $ => prec.dynamic(-1, classed($)),
    _empty_class: _ => prec.dynamic(-1, seq("[", optional("^"), "]")),
    _first: $ => alias("]", $.class_character),

    _class_item: $ =>
      choice(
        prec.right(seq($._bound, optional(alias("-", $.class_character)))),
        $.class_range,
        $.posix_character_class,
        "&&",
        alias($._class_in_class, $.character_class),
      ),
    class_range: $ => prec.right(1, seq($._bound, "-", $._bound)),
    _bound: $ => choice($._class_character, $._escape, alias($.boundary_assertion, $.control_escape)),
    _class_character: $ =>
      choice(
        ...[$._char, $._digit, ..."$.|?*+()[{},-"].map(it => alias(it, $.class_character)),
        prec(-1, alias("^", $.class_character)),
      ),
    posix_character_class: _ => token(choice(/\[:\^?[a-zA-Z]+:\]/, /\[\.[^\]]+\.\]/, /\[=[^\]]+=\]/)),

    // Groups

    _group: $ =>
      choice(
        $.anonymous_capturing_group,
        $.backtracking_verb,
        $.conditional_group,
        $.inline_flags_group,
        $.lookaround_assertion,
        $.named_capturing_group,
        $.named_group_backreference,
        $.non_capturing_group,
        $.subroutine_call,
      ),

    anonymous_capturing_group: $ => opened($, "("),
    non_capturing_group: $ => opened($, choice("(?:", "(?>", "(?|", "(?~")),
    lookaround_assertion: $ => opened($, seq(choice("(?", "(?<"), choice("=", "!"))),
    named_capturing_group: $ =>
      opened(
        $,
        choice(
          seq(choice("(?<", "(?P<"), optional($.group_name), optional(seq("-", $.group_name)), ">"),
          seq("(?'", $.group_name, "'"),
        ),
      ),
    inline_flags_group: $ =>
      seq("(?", choice($.flags, seq(optional($.flags), "-", $.flags)), optional(seq(":", repeat($._item))), ")"),
    flags: _ => /\^?[a-zA-Z]+[0-9]*/,

    // `(?(1)a|b)`, `(?(<a>)b)` and `(?(?=a)b|c)`
    conditional_group: $ =>
      opened(
        $,
        seq(
          "(?",
          choice(
            $.lookaround_assertion,
            seq("(", choice($.group_name, seq("<", $.group_name, ">"), seq("'", $.group_name, "'")), ")"),
          ),
        ),
      ),

    named_group_backreference: $ => seq("(?P=", $.group_name, ")"),
    // `(?R)`, `(?-1)`, `(?&a)` and `(?P>a)`
    subroutine_call: $ =>
      seq(choice(seq("(?", alias(choice("R", /[+-]?[0-9]+/), $.group_name)), seq(choice("(?&", "(?P>"), $.group_name)), ")"),
    // `(*SKIP)`
    backtracking_verb: _ => /\(\*[a-zA-Z_]+[0-9]*([:=][^)]*)?\)/,

    group_name: _ => /[+-]?[\p{L}\p{N}_]+/,

    // Escapes

    _escape: $ =>
      choice(
        $.backreference_escape,
        $.character_class_escape,
        $.control_escape,
        $.control_letter_escape,
        $.decimal_escape,
        $.identity_escape,
        $.quoted_text,
        $.unicode_character_escape,
      ),

    boundary_assertion: _ => token(choice(/\\[bBAzZGK]/, /\\[bB]\{[a-z-]+\}/)),
    backreference_escape: $ =>
      seq(
        choice("\\g", "\\k"),
        choice(
          seq("<", $.group_name, ">"),
          seq("'", $.group_name, "'"),
          seq("{", $.group_name, "}"),
          alias(token.immediate(/[+-]?[0-9]+/), $.group_name),
        ),
      ),
    decimal_escape: _ => /\\[1-9][0-9]*/,
    character_class_escape: $ =>
      choice(
        /\\[dDhHNRsSvVwWX]/,
        /\\[pP][A-Za-z]/,
        seq(
          /\\[pP]/,
          "{",
          optional("^"),
          optional(seq($.unicode_property_name, choice("=", ":"))),
          $.unicode_property_value,
          "}",
        ),
      ),
    unicode_property_name: $ => $._property,
    unicode_property_value: $ => $._property,
    _property: _ => /[a-zA-Z0-9_&\- .]+/,
    unicode_character_escape: _ =>
      token(
        choice(
          new RegExp(`\\\\u${HEX}{4}`),
          new RegExp(`\\\\U${HEX}{8}`),
          new RegExp(`\\\\[ux]\\{${HEX}+\\}`),
          /\\o\{[0-7]+\}/,
          /\\N\{[^}]*\}/,
        ),
      ),
    control_escape: _ => token(choice(/\\[aefnrt]/, /\\0[0-7]{0,2}/, new RegExp(`\\\\x${HEX}{0,2}`))),
    control_letter_escape: _ => /\\c[ -~]/,
    // `\Qa.b\E`
    quoted_text: _ => /\\Q([^\\]|\\[^E])*(\\E)?/,
    identity_escape: _ => token(prec(-1, /\\([^a-zA-Z0-9]|[a-zA-Z])?/)),

    // What a string has of a pattern can end before what it opens

    _unclosed: $ => choice($._unclosed_class, $._unclosed_group),
    _unclosed_class: $ => prec.dynamic(-3, seq("[", optional("^"), optional($._first), repeat($._class_item))),
    _unclosed_group: $ =>
      prec.dynamic(
        -3,
        seq(
          choice("(", "(?:", "(?>", "(?|", "(?~", seq(choice("(?", "(?<"), choice("=", "!"))),
          repeat($._item),
          optional($._unclosed),
        ),
      ),
  },
});
