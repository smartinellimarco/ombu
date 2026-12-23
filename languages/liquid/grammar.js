// https://shopify.github.io/liquid/, with the tags of Shopify and the ones of Jekyll.
// The statements are twice: between `{%` and `%}`, and one per line inside of {% liquid %}.
const sep1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

const tagged = {
  tag: ($, ...rules) => seq(alias($._tag_start, "{%"), ...rules, $._tag_end),
  clause: ($, ...rules) => seq(alias($._clause_start, "{%"), ...rules, $._tag_end),
  body: $ => optional($.block),
  between: $ => repeat(choice($.template_content, $.comment)),
  elsif: $ => $.elsif_clause,
  else: $ => $.else_clause,
  when: $ => $.when_clause,
};

const lined = {
  tag: ($, ...rules) => seq(...rules, $._line_end),
  clause: ($, ...rules) => seq(...rules, $._line_end),
  body: $ => optional(alias($._lines, $.block)),
  between: $ => repeat(alias($._comment_line, $.comment)),
  elsif: $ => alias($._elsif_lines, $.elsif_clause),
  else: $ => alias($._else_lines, $.else_clause),
  when: $ => alias($._when_lines, $.when_clause),
};

const if_ = ($, on, name) =>
  seq(
    on.tag($, name, field("condition", $._expression)),
    field("consequence", on.body($)),
    repeat(field("alternative", on.elsif($))),
    optional(field("alternative", on.else($))),
    on.clause($, `end${name}`),
  );

const elsif = ($, on) => seq(on.clause($, "elsif", field("condition", $._expression)), on.body($));

const else_ = ($, on) => seq(on.clause($, "else"), on.body($));

const case_ = ($, on) =>
  seq(
    on.tag($, "case", field("value", $._expression)),
    on.between($),
    repeat(on.when($)),
    optional(field("alternative", on.else($))),
    on.clause($, "endcase"),
  );

const when = ($, on) =>
  seq(on.clause($, "when", sep1(field("value", $._value), choice(",", "or"))), on.body($));

const for_ = ($, on, name) =>
  seq(
    on.tag(
      $,
      name,
      field("item", $.identifier),
      "in",
      field("iterator", $._value),
      repeat(seq(optional(","), choice($.argument, "reversed"))),
    ),
    field("body", on.body($)),
    optional(field("alternative", on.else($))),
    on.clause($, `end${name}`),
  );

const capture = ($, on) =>
  seq(
    on.tag($, "capture", field("name", choice($.identifier, $.string))),
    field("value", on.body($)),
    on.clause($, "endcapture"),
  );

const form = ($, on) =>
  seq(
    on.tag($, "form", field("type", $._value), optional(seq(",", $._arguments))),
    field("body", on.body($)),
    on.clause($, "endform"),
  );

const paginate = ($, on) =>
  seq(
    on.tag($, "paginate", field("item", $._value), "by", field("size", $._value), optional(seq(",", $._arguments))),
    field("body", on.body($)),
    on.clause($, "endpaginate"),
  );

const ifchanged = ($, on) =>
  seq(on.tag($, "ifchanged"), field("body", on.body($)), on.clause($, "endifchanged"));

module.exports = grammar({
  name: "liquid",

  extras: _ => [/\s/],

  externals: $ => [
    $.front_matter,
    $.template_content,
    $._tag_start,
    $._clause_start,
    $._line_end,
    $.raw_content,
    $._verbatim,
    $._comment_text,
    $._comment_lines,
    $._tag_comment,
    $._line_comment,
    $._doc_text,
    $._error,
  ],

  word: $ => $.identifier,

  rules: {
    program: $ => seq(optional($.front_matter), repeat($._node)),

    block: $ => repeat1($._node),

    _node: $ => choice($.template_content, $._liquid),

    _liquid: $ =>
      choice(
        $.output,
        $.comment,
        $.doc,
        $.tag,
        $.liquid_tag,
        $.if_statement,
        $.unless_statement,
        $.case_statement,
        $.for_statement,
        $.tablerow_statement,
        $.capture_statement,
        $.form_statement,
        $.paginate_statement,
        $.ifchanged_statement,
        $.style_statement,
        $.highlight_statement,
        $.raw_statement,
        $.schema_statement,
        $.stylesheet_statement,
        $.javascript_statement,
      ),

    output: $ => seq(choice("{{", "{{-"), optional($._expression), choice("}}", "-}}")),

    _tag_end: _ => choice("%}", "-%}"),

    tag: $ => tagged.tag($, $._statement),

    liquid_tag: $ => tagged.tag($, "liquid", optional(alias($._lines, $.block))),

    _lines: $ => repeat1($._line),

    _line: $ =>
      choice(
        lined.tag($, $._statement),
        alias($._comment_line, $.comment),
        alias($._if_lines, $.if_statement),
        alias($._unless_lines, $.unless_statement),
        alias($._case_lines, $.case_statement),
        alias($._for_lines, $.for_statement),
        alias($._tablerow_lines, $.tablerow_statement),
        alias($._capture_lines, $.capture_statement),
        alias($._form_lines, $.form_statement),
        alias($._paginate_lines, $.paginate_statement),
        alias($._ifchanged_lines, $.ifchanged_statement),
      ),

    // Statements

    _statement: $ =>
      choice(
        $.assign_statement,
        $.echo_statement,
        $.increment_statement,
        $.decrement_statement,
        $.cycle_statement,
        $.break_statement,
        $.continue_statement,
        $.render_statement,
        $.include_statement,
        $.section_statement,
        $.sections_statement,
        $.content_for_statement,
        $.layout_statement,
        $.link_statement,
        $.custom_statement,
      ),

    assign_statement: $ =>
      seq("assign", field("name", choice($.identifier, $.access)), "=", field("value", $._expression)),

    echo_statement: $ => seq("echo", optional($._expression)),

    increment_statement: $ => seq("increment", field("name", $.identifier)),

    decrement_statement: $ => seq("decrement", field("name", $.identifier)),

    cycle_statement: $ => seq("cycle", optional(seq(field("group", $._value), ":")), sep1($._value, ",")),

    break_statement: _ => "break",

    continue_statement: _ => "continue",

    render_statement: $ => seq("render", field("file", $._value), repeat($._with), optional($._more_arguments)),

    // {% include 'a' with b, c: d %}, and of Jekyll, {% include a/{{ b }}.html c=d %}
    include_statement: $ =>
      seq(
        choice("include", "include_cached", "include_relative"),
        field("file", choice($.string, $.identifier, alias($._path, $.path))),
        choice(seq(repeat($._with), optional($._more_arguments)), repeat1($.parameter)),
      ),

    _path: $ => prec.right(repeat1(choice(/[\w@-]*[.\/][\w@.\/-]*/, $.output))),

    _with: $ =>
      seq(choice("for", "with"), field("value", $._value), optional(seq("as", field("name", $.identifier)))),

    section_statement: $ => seq("section", field("file", $.string), optional($._more_arguments)),

    sections_statement: $ => seq("sections", field("file", $.string)),

    content_for_statement: $ => seq("content_for", field("name", $.string), optional($._more_arguments)),

    layout_statement: $ => seq("layout", field("file", choice($.string, $.identifier, "none"))),

    link_statement: $ =>
      seq(choice("link", "post_url"), alias(repeat1(choice(/[^\s{%]+/, $.output)), $.path)),

    // The ones of a plugin
    custom_statement: $ =>
      seq(
        field("name", alias($.identifier, $.custom_keyword)),
        repeat(choice($._expression, $.argument, $.parameter, ",", alias(/[\w@.-]*\/[\w@.\/-]*/, $.path))),
      ),

    // Statements with a body

    if_statement: $ => if_($, tagged, "if"),
    unless_statement: $ => if_($, tagged, "unless"),
    elsif_clause: $ => elsif($, tagged),
    else_clause: $ => else_($, tagged),
    case_statement: $ => case_($, tagged),
    when_clause: $ => when($, tagged),
    for_statement: $ => for_($, tagged, "for"),
    tablerow_statement: $ => for_($, tagged, "tablerow"),
    capture_statement: $ => capture($, tagged),
    form_statement: $ => form($, tagged),
    paginate_statement: $ => paginate($, tagged),
    ifchanged_statement: $ => ifchanged($, tagged),

    _if_lines: $ => if_($, lined, "if"),
    _unless_lines: $ => if_($, lined, "unless"),
    _elsif_lines: $ => elsif($, lined),
    _else_lines: $ => else_($, lined),
    _case_lines: $ => case_($, lined),
    _when_lines: $ => when($, lined),
    _for_lines: $ => for_($, lined, "for"),
    _tablerow_lines: $ => for_($, lined, "tablerow"),
    _capture_lines: $ => capture($, lined),
    _form_lines: $ => form($, lined),
    _paginate_lines: $ => paginate($, lined),
    _ifchanged_lines: $ => ifchanged($, lined),

    style_statement: $ =>
      seq(
        tagged.tag($, "style"),
        repeat(choice(alias($.template_content, $.style_content), $._liquid)),
        tagged.clause($, "endstyle"),
      ),

    // {% highlight ruby linenos %}
    highlight_statement: $ =>
      seq(
        tagged.tag(
          $,
          "highlight",
          field("language", alias(/[\w+#.-]+/, $.language)),
          repeat(choice($.identifier, $.parameter)),
        ),
        repeat(choice(alias($.template_content, $.code), $._liquid)),
        tagged.clause($, "endhighlight"),
      ),

    // Statements whose body isn't Liquid

    raw_statement: $ => seq(tagged.tag($, "raw"), optional($.raw_content), tagged.tag($, "endraw")),

    schema_statement: $ =>
      seq(tagged.tag($, "schema"), optional(alias($._verbatim, $.json_content)), tagged.tag($, "endschema")),

    stylesheet_statement: $ =>
      seq(
        tagged.tag($, "stylesheet"),
        optional(alias($._verbatim, $.style_content)),
        tagged.tag($, "endstylesheet"),
      ),

    javascript_statement: $ =>
      seq(
        tagged.tag($, "javascript"),
        optional(alias($._verbatim, $.js_content)),
        tagged.tag($, "endjavascript"),
      ),

    comment: $ =>
      choice(
        tagged.tag($, alias($._tag_comment, $.comment_text)),
        seq(tagged.tag($, "comment"), optional(alias($._comment_text, $.comment_text)), tagged.tag($, "endcomment")),
      ),

    _comment_line: $ =>
      choice(
        seq(alias($._line_comment, $.comment_text), $._line_end),
        seq("comment", $._line_end, optional(alias($._comment_lines, $.comment_text)), "endcomment", $._line_end),
      ),

    // https://shopify.dev/docs/storefronts/themes/tools/liquid-doc

    doc: $ =>
      seq(
        tagged.tag($, "doc"),
        optional(alias($._doc_text, $.doc_content)),
        repeat(choice($.doc_param, $.doc_description, $.doc_example)),
        tagged.tag($, "enddoc"),
      ),

    doc_param: $ =>
      seq(
        "@param",
        optional(seq("{", field("type", alias(/[^{}\s]+/, $.type)), "}")),
        field("name", choice($._documented, seq("[", $._documented, "]"))),
        optional(alias($._doc_text, $.doc_content)),
      ),

    _documented: $ => prec(1, choice($.identifier, $.access)),

    doc_description: $ => seq(choice("@description", "@prompt"), optional(alias($._doc_text, $.doc_content))),

    doc_example: $ => seq("@example", optional(alias($._doc_text, $.code))),

    // Expressions

    _expression: $ => choice($._value, $.binary_expression, $.parenthesized_expression, $.filter_expression),

    _value: $ => choice($.identifier, $.access, $.string, $.number, $.boolean, $.nil, $.range),

    // They go from right to left: https://shopify.dev/docs/api/liquid/basics#operators
    binary_expression: $ =>
      choice(
        prec.right(2, seq(field("left", $._expression), field("operator", choice("and", "or")), field("right", $._expression))),
        prec.left(
          3,
          seq(
            field("left", $._expression),
            field("operator", choice("==", "!=", "<>", "<", ">", "<=", ">=", "contains")),
            field("right", $._expression),
          ),
        ),
      ),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    filter_expression: $ =>
      prec.left(
        1,
        seq(
          field("value", $._expression),
          "|",
          field("name", alias($.identifier, $.filter_name)),
          optional(seq(":", $._arguments)),
        ),
      ),

    _arguments: $ => prec.right(seq(sep1(choice($._value, $.argument), ","), optional(","))),

    _more_arguments: $ => seq(optional(","), $._arguments),

    // limit: 4, closest.product: product
    argument: $ => seq(field("name", choice($.identifier, $.access, $.string)), ":", field("value", $._value)),

    // {% include a.html name="value" %}
    parameter: $ => seq(field("name", $.identifier), "=", field("value", $._value)),

    range: $ => seq("(", field("start", $._value), "..", field("end", $._value), ")"),

    // a.b, a["b"], a[0], ["a"]
    access: $ =>
      choice(
        seq($._accessed, ".", field("property", $.identifier)),
        seq(optional($._accessed), "[", field("index", $._value), "]"),
      ),

    _accessed: $ => prec(1, field("object", choice($.identifier, $.access))),

    identifier: _ => /[\p{L}_][\p{L}\p{N}_-]*\??/,

    // Jekyll has escapes in what it includes
    string: _ => choice(/"([^"\\]|\\.)*"/, /'([^'\\]|\\.)*'/, /"[^"]*"/, /'[^']*'/),

    number: _ => /-?\d+(\.\d+)?/,

    boolean: _ => choice("false", "true"),

    nil: _ => choice("blank", "empty", "nil", "null"),
  },
});
