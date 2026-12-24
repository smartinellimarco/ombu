// https://strictdoc.readthedocs.io/en/stable/stable/docs/strictdoc_01_user_guide.html#SECTION-UG-Document-structure
module.exports = grammar({
  name: "strictdoc",

  // What the texts of a document are written in is said at its start, by the `MARKUP` of its options
  externals: $ => [$._markup, $.html, $.markdown, $.plain, $.rst, $._indent, $._item_indent, $._dedent, $._recovery],

  extras: $ => [/\s/],

  rules: {
    document: $ => repeat(choice($.node, $.composite_node)),

    // [REQUIREMENT] and its fields
    node: $ => seq("[", field("type", $.node_type), "]", optional($._body)),

    // [[SECTION]] … [[/SECTION]]
    composite_node: $ => seq($.opening, optional($._body), repeat(choice($.node, $.composite_node)), $.closing),

    opening: $ => seq("[[", field("type", $.node_type), "]]"),

    closing: $ => seq("[[/", field("type", $.node_type), "]]"),

    // In a document inside another its fields aren't in the first column
    _body: $ => choice(repeat1($.field), $._fields),

    node_type: _ => /[A-Z][\w-]*/,

    // UID: A-1
    field: $ =>
      choice(
        seq(field("name", $.field_name), token.immediate(":"), optional(choice($._value, $._fields, repeat1($.item)))),
        seq(field("name", alias("MARKUP", $.field_name)), token.immediate(":"), field("value", alias($._markup, $.value))),
      ),

    // OPTIONS:
    //   MARKUP: HTML
    _fields: $ => seq($._indent, repeat1($.field), $._dedent),

    // - TYPE: Parent
    //   VALUE: A-1
    item: $ => seq("-", $._item_indent, repeat1($.field), $._dedent),

    field_name: _ => /[A-Za-z][\w-]*/,

    _value: $ =>
      choice(
        field("value", $.multiline_text),
        seq(token.immediate(/[ \t]+/), field("value", choice($.choice, $.value))),
      ),

    value: _ => token.immediate(prec(-1, /[^\s>]([^\r\n]*[^\s])?|>[^\s>][^\r\n]*/)),

    // SingleChoice(A, B)
    choice: $ =>
      seq(
        field("type", alias(token.immediate(prec(1, /(Single|Multiple)Choice/)), $.choice_type)),
        token.immediate("("),
        $.option,
        repeat(seq(",", $.option)),
        ")",
      ),

    option: _ => /"[^"\r\n]*"|[^,()"\s]([^,()\r\n]*[^,()\s])?/,

    // >>>
    // Text
    // <<<
    multiline_text: $ => seq(alias(token.immediate(/[ \t]*>>>/), ">>>"), repeat(choice($.html, $.markdown, $.plain, $.rst, $.link, $.anchor)), "<<<"),

    // [LINK: a, Title]
    link: $ => seq("[LINK:", field("target", $.identifier), optional(seq(",", field("title", $.title))), "]"),

    // [ANCHOR: a, Title]
    anchor: $ => seq("[ANCHOR:", field("name", $.identifier), optional(seq(",", field("title", $.title))), "]"),

    identifier: _ => /[^\s,\]]([^,\]\r\n]*[^\s,\]])?/,

    title: _ => /[^\s,\]]([^\]\r\n]*[^\s\]])?/,
  },
});
