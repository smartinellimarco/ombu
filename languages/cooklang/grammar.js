// https://cooklang.org/docs/spec/
module.exports = grammar({
  name: "cooklang",

  // A name of many words, which is one only when a `{` comes after it.
  externals: $ => [$._words],

  extras: _ => [],

  rules: {
    recipe: $ => seq(optional($.front_matter), optional($._line), repeat(seq($._newline, optional($._line)))),

    _newline: _ => /\r?\n/,

    front_matter: $ => seq($.fence, alias(repeat(choice($._yaml_line, $._newline)), $.yaml), $.fence),

    fence: _ => token(prec(2, /---[ \t]*/)),

    _yaml_line: _ => token(prec(-1, /[^\n]+/)),

    _line: $ => choice($.metadata, $.section, $.note, $.comment, $.step),

    metadata: $ =>
      seq(alias(token(prec(1, /[ \t]*>>/)), ">>"), field("key", $.key), ":", optional(field("value", $.value))),

    key: _ => /[^:\n]+/,

    value: _ => /[^\n]+/,

    // `= Dough` and `== Dough ==`
    section: $ => seq(alias(token(prec(1, /=+/)), "="), optional($.title), optional(alias(/=+/, "="))),

    title: _ => /[^=\n]+/,

    note: $ => prec.right(seq(alias(token(prec(1, /[ \t]*>/)), ">"), $.step)),

    step: $ => prec.right(seq($._item_of_step, repeat(choice($._item_of_step, $.comment)))),

    _item_of_step: $ => choice($._text, $.ingredient, $.cookware, $.timer, $.block_comment),

    _text: _ => token(choice(/[^@#~\[\-\n]+/, /[@#~][ \t]/, prec(-1, /[@#~\[\-]/))),

    comment: _ => token(prec(1, /--[^\n]*/)),

    block_comment: _ => token(prec(1, /\[-([^\-]|-+[^\-\]])*-+\]/)),

    ingredient: $ => prec.right(seq("@", optional($.modifier), $._item, optional($.preparation))),

    cookware: $ => prec.right(seq("#", optional($.modifier), $._item, optional($.preparation))),

    // `~ 6` is text
    timer: $ => seq("~", choice($._item, $._amount)),

    // `@&` is one said before, `@@` another recipe, `@?` one that can be left out
    modifier: _ => token.immediate(/[@&?+\-]+/),

    // With no brackets the name is one word.
    _item: $ => choice(seq(alias($._words, $.name), $._amount), alias($._word, $.name)),

    _word: _ => token.immediate(/[\p{L}\p{N}\p{M}_][\p{L}\p{N}\p{M}_'\u2019\-]*/),

    _amount: $ => seq(token.immediate("{"), optional($.amount), "}"),

    amount: $ => choice($.quantity, seq(optional($.quantity), "%", optional($.units))),

    quantity: _ => /[^%{}\n]+/,

    units: _ => /[^%{}\n]+/,

    preparation: _ => token.immediate(/\([^()\n]*\)/),
  },
});
