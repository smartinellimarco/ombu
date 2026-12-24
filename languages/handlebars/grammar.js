// inherits: _handlebars

// https://handlebarsjs.com/guide/
// https://github.com/handlebars-lang/handlebars-parser/blob/main/src/handlebars.yy
// https://mustache.github.io/mustache.5.html

module.exports = grammar({
  name: "handlebars",

  externals: $ => [$.content, $._raw_content],

  ...invocation,

  rules: {
    template: $ => repeat($._item),

    _item: $ =>
      choice(
        $.block,
        $.block_params,
        $.comment,
        $.content,
        $.mustache,
        $.partial,
        $.raw_block,
        $.set_delimiter,
      ),

    // {{a.b "c" d=e}}, {{{a}}}, {{&a}}
    mustache: $ =>
      choice(
        seq($._open, alias($._dollar_call, $.call_expression), $._close),
        seq($._open, optional(choice("&", "*")), $._invocation, $._close),
        seq(choice("{{{", "{{~{"), $._invocation, choice("}}}", "}~}}")),
      ),

    // {{$a "b"}} is of Meteor, and {{$a}} is a block of Mustache
    _dollar_call: $ => seq(alias($._dollar, "$"), field("function", $.identifier), $._arguments),

    _dollar: _ => token(prec(1, "$")),

    // {{> a/b c d=e}}
    partial: $ =>
      seq($._open, ">", optional("*"), field("name", $._expression), optional($._arguments), $._close),

    // {{#a b as |c|}} … {{else d}} … {{/a}}
    block: $ => seq($.block_start, repeat(choice($._item, $.else_tag)), $.block_end),

    block_start: $ =>
      seq(
        $._open,
        choice(
          seq(
            choice(seq("#", optional(choice("*", ">"))), "<", "^"),
            $._invocation,
            optional($.block_params),
          ),
          seq(alias($._dollar, "$"), $.identifier),
        ),
        $._close,
      ),

    else_tag: $ =>
      seq(
        $._open,
        choice("^", seq("else", optional(seq($._invocation, optional($.block_params))))),
        $._close,
      ),

    block_end: $ => seq($._open, "/", field("name", $._expression), $._close),

    // {{{{a}}}} … {{{{/a}}}}
    raw_block: $ => seq($.raw_start, optional(alias($._raw_content, $.raw_content)), $.raw_end),

    raw_start: $ => seq("{{{{", $._invocation, "}}}}"),

    raw_end: $ => seq("{{{{/", field("name", $._expression), "}}}}"),

    // {{=<% %>=}}
    set_delimiter: _ => token(prec(1, /\{\{=[^}]*=\}\}/)),

    _open: _ => choice("{{", "{{~"),

    _close: _ => choice("}}", "~}}"),

    // In a tag of Ember too: <A as |b c|>
    block_params: $ => seq("as", "|", repeat1($.identifier), "|"),

    comment: _ =>
      token(
        choice(
          /\{\{~?!([^}]|\}[^}])*\}\}/,
          prec(1, /\{\{~?!--([^-]|-[^-]|--+[^-~}]|--+~[^}]|--+\}[^}])*--+~?\}\}/),
        ),
      ),

    ...invocation.rules,
  },
});
