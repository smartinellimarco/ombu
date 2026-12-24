// https://www.mediawiki.org/wiki/Help:Formatting
// https://www.mediawiki.org/wiki/Preprocessor_ABNF
const heading = ($, mark, sign) =>
  prec.right(
    seq(
      mark,
      alias(sign, $.heading_marker),
      field("title", $.title),
      $._heading_end,
      alias(sign, $.heading_marker),
      optional($._newline),
    ),
  );

const section = ($, title, ...inner) =>
  prec.right(seq(title, repeat(choice($._block, ...inner.map(it => alias(it, $.section))))));

const item = ($, marker, ...rest) =>
  prec.right(
    seq(marker, repeat(choice($._inline, $.table)), ...rest, optional($._newline)),
  );

const tag = ($, mark, end = ">") =>
  seq(mark, "<", field("name", $.tag_name), repeat(choice($._tag_attribute, "\n")), end);

const quoted = ($, signs, ...inside) => {
  const between = (quote, text) =>
    seq(
      quote,
      repeat(choice(alias(text, $.attribute_text), $._transclusion, ...inside)),
      optional(quote),
    );

  return prec.right(
    choice(
      ...['"', "'"].map(quote =>
        between(quote, new RegExp(`[^${quote}<>{\\n${signs}]+|[{<]`)),
      ),
    ),
  );
};

const attribute = ($, value) =>
  prec.right(
    seq(
      field("name", $.attribute_name),
      optional(
        seq(
          "=",
          field(
            "value",
            choice(value, alias(/([^\s"'<>|{}\/]|\/[^>\s])+/, $.attribute_value), $._transclusion),
          ),
        ),
      ),
    ),
  );

module.exports = grammar({
  name: "wikitext",

  // Anything is right in a wiki: what opens and never closes is text. The scanner looks for the end of
  // each thing, and says what it is with a mark of no width before it.
  externals: $ => [
    $.comment,
    $._after_comment,
    $._newline,
    $._plain,
    $._literal,
    $._heading1,
    $._heading2,
    $._heading3,
    $._heading4,
    $._heading5,
    $._heading6,
    $._heading_end,
    $._redirect,
    $._unordered,
    $._ordered,
    $._definition,
    $.horizontal_rule,
    $._preformatted,
    $._table_start,
    $._table_end,
    $._table_cut,
    $._caption,
    $._row,
    $._cell,
    $._header,
    $._with_attributes,
    $._without_attributes,
    $._template,
    $._template_end,
    $._parameter,
    $._parameter_end,
    $._name,
    $.function_name,
    $._pipe,
    $._named,
    $._positional,
    $._link,
    $._file,
    $._link_end,
    $.link_target,
    $.file_option,
    $._file_caption,
    $._external,
    $._external_end,
    $.url,
    $._bold,
    $._bold_end,
    $._italic,
    $._italic_end,
    $._element,
    $._raw,
    $._gallery,
    $._void,
    $._lone,
    $._element_end,
    $._lone_end,
    $.raw_text,
    $.entity,
    $.signature,
    $.behavior_switch,
  ],

  extras: $ => [/[ \t\r]/, $.comment, $._after_comment],

  rules: {
    document: $ =>
      seq(
        optional($.redirect),
        repeat($._block),
        repeat(
          choice(
            alias($._section1, $.section),
            alias($._section2, $.section),
            alias($._section3, $.section),
            alias($._section4, $.section),
            alias($._section5, $.section),
            alias($._section6, $.section),
          ),
        ),
      ),

    // #REDIRECT [[a]]
    redirect: $ =>
      seq(
        alias(seq($._redirect, token.immediate(/[^\s:\[]+/)), $.redirect_keyword),
        optional(":"),
        $.wikilink,
      ),

    _section1: $ =>
      section($, $.heading1, $._section2, $._section3, $._section4, $._section5, $._section6),
    _section2: $ => section($, $.heading2, $._section3, $._section4, $._section5, $._section6),
    _section3: $ => section($, $.heading3, $._section4, $._section5, $._section6),
    _section4: $ => section($, $.heading4, $._section5, $._section6),
    _section5: $ => section($, $.heading5, $._section6),
    _section6: $ => section($, $.heading6),

    heading1: $ => heading($, $._heading1, "="),
    heading2: $ => heading($, $._heading2, "=="),
    heading3: $ => heading($, $._heading3, "==="),
    heading4: $ => heading($, $._heading4, "===="),
    heading5: $ => heading($, $._heading5, "====="),
    heading6: $ => heading($, $._heading6, "======"),
    _heading: $ =>
      choice($.heading1, $.heading2, $.heading3, $.heading4, $.heading5, $.heading6),
    title: $ => prec.right(repeat1($._inline)),

    _block: $ =>
      choice($.paragraph, $.preformatted, $.list, $.table, $.horizontal_rule, $._newline),

    // What is inside of something else, which has no paragraphs of its own
    _content: $ =>
      choice($._inline, $.list, $.table, $._heading, $.horizontal_rule, $._newline),

    paragraph: $ => prec.right(repeat1($._line)),
    _line: $ => prec.right(seq(repeat1($._inline), optional($._newline))),

    // Lines that start with a blank
    preformatted: $ =>
      prec.right(
        repeat1(prec.right(seq($._preformatted, repeat1($._inline), optional($._newline)))),
      ),

    // * a
    // *# b
    // ; term : what it is
    list: $ => prec.right(repeat1(choice($.unordered_item, $.ordered_item, $.definition_item))),
    unordered_item: $ => item($, alias($._unordered, $.list_marker)),
    ordered_item: $ => item($, alias($._ordered, $.list_marker)),
    definition_item: $ =>
      item(
        $,
        alias($._definition, $.list_marker),
        optional(seq(alias($._definition, $.list_marker), repeat(choice($._inline, $.table)))),
      ),

    // {| class="wikitable"
    // |+ caption
    // ! a !! b
    // |-
    // | c || style="color: red" | d
    // |}
    table: $ =>
      seq(
        alias($._table_start, "{|"),
        repeat($._row_attribute),
        choice(
          $._table_cut,
          seq(
            $._newline,
            repeat($._content),
            repeat(choice($.table_caption, $.table_header, $.table_cell)),
            repeat($.table_row),
            choice(alias($._table_end, "|}"), $._table_cut),
          ),
        ),
      ),
    table_row: $ =>
      prec.right(
        seq(
          alias($._row, "|-"),
          repeat($._row_attribute),
          optional(
            seq(
              $._newline,
              repeat($._content),
              repeat(choice($.table_caption, $.table_header, $.table_cell)),
            ),
          ),
        ),
      ),
    table_caption: $ => prec.right(seq(alias($._caption, "|+"), $._cell_content)),
    table_header: $ => prec.right(seq(alias($._header, "!"), $._cell_content)),
    table_cell: $ => prec.right(seq(alias($._cell, "|"), $._cell_content)),
    _cell_content: $ =>
      prec.right(
        seq(
          choice(
            $._without_attributes,
            seq($._with_attributes, repeat($._cell_attribute), "|"),
          ),
          optional(alias($._cell_text, $.content)),
        ),
      ),
    _cell_text: $ => prec.right(repeat1($._content)),

    _inline: $ =>
      choice(
        $.text,
        $.bold,
        $.italic,
        $.wikilink,
        $.file_link,
        $.external_link,
        $.url,
        $._transclusion,
        $._tag,
        $.entity,
        $.signature,
        $.behavior_switch,
      ),

    text: $ => prec.right(repeat1(choice($._plain, seq($._literal, /./)))),

    bold: $ => prec.right(seq($._bold, "'''", repeat($._inline), optional(seq($._bold_end, "'''")))),
    italic: $ => prec.right(seq($._italic, "''", repeat($._inline), optional(seq($._italic_end, "''")))),

    // [[a#b|text]]
    wikilink: $ =>
      seq(
        $._link,
        "[[",
        field("target", $._target),
        optional(seq(alias($._pipe, "|"), optional(field("text", $.link_text)))),
        alias($._link_end, "]]"),
      ),
    link_text: $ => repeat1(choice($._inline, $._newline)),
    _target: $ => repeat1(choice($.link_target, $._transclusion)),

    // [[File:a.png|thumb|100px|caption]]
    file_link: $ =>
      seq(
        $._file,
        "[[",
        field("target", $._target),
        repeat(
          seq(
            alias($._pipe, "|"),
            choice($.file_option, seq($._file_caption, optional($.file_caption))),
          ),
        ),
        alias($._link_end, "]]"),
      ),
    file_caption: $ => repeat1($._content),

    // [https://a.b text]
    external_link: $ =>
      seq(
        $._external,
        "[",
        field("target", choice($.url, $._transclusion)),
        optional(field("text", $.link_text)),
        alias($._external_end, "]"),
      ),

    _transclusion: $ => choice($.template, $.parser_function, $.parameter),

    // {{a|b|c=d}}
    template: $ =>
      seq(
        $._template,
        "{{",
        repeat($._newline),
        optional(seq(field("name", $.template_name), repeat($._newline))),
        repeat($.argument),
        alias($._template_end, "}}"),
      ),
    template_name: $ =>
      prec.right(repeat1(choice($._name, $._transclusion, $._tag, seq($._literal, /./)))),

    // {{#if: a | b | c}}
    parser_function: $ =>
      seq(
        $._template,
        "{{",
        repeat($._newline),
        field("name", $.function_name),
        ":",
        optional(field("value", alias($._argument_value, $.function_value))),
        repeat($.argument),
        alias($._template_end, "}}"),
      ),

    argument: $ =>
      seq(
        alias($._pipe, "|"),
        choice($._positional, seq($._named, repeat($._newline), field("name", $.argument_name), "=")),
        optional(field("value", $.argument_value)),
      ),
    argument_name: _ => /[^\s|{}<\[\]=]([^\n|{}<\[\]=]*[^\s|{}<\[\]=])?/,
    argument_value: $ => $._argument_value,
    _argument_value: $ => repeat1($._content),

    // {{{a|b}}}
    parameter: $ =>
      seq(
        $._parameter,
        "{{{",
        repeat($._newline),
        optional(seq(field("name", $.parameter_name), repeat($._newline))),
        optional(
          seq(alias($._pipe, "|"), optional(field("default", $.parameter_default))),
        ),
        alias($._parameter_end, "}}}"),
      ),
    parameter_name: $ =>
      prec.right(repeat1(choice($._name, $._transclusion, $._tag, seq($._literal, /./)))),
    parameter_default: $ => repeat1($._content),

    _tag: $ =>
      choice(
        $.element,
        $.raw_element,
        $.gallery,
        $.void_tag,
        alias($._lone_start_tag, $.start_tag),
        alias($._lone_end_tag, $.end_tag),
      ),
    element: $ => seq($.start_tag, repeat($._content), $.end_tag),
    raw_element: $ =>
      seq(alias($._raw_start_tag, $.start_tag), optional($.raw_text), $.end_tag),
    gallery: $ =>
      seq(
        alias($._gallery_start_tag, $.start_tag),
        repeat(choice($.gallery_item, $._newline)),
        $.end_tag,
      ),
    // a.jpg|caption
    gallery_item: $ =>
      prec.right(
        seq(
          field("target", alias(token(prec(-1, /[^\s|<][^|<\n]*/)), $.link_target)),
          optional(seq("|", optional(field("caption", alias($.title, $.file_caption))))),
        ),
      ),

    start_tag: $ => tag($, $._element),
    _raw_start_tag: $ => tag($, $._raw),
    _gallery_start_tag: $ => tag($, $._gallery),
    _lone_start_tag: $ => tag($, $._lone),
    void_tag: $ => tag($, $._void, choice(">", "/>")),
    end_tag: $ => seq($._element_end, "</", field("name", $.tag_name), repeat(/[^>]/), ">"),
    _lone_end_tag: $ => seq($._lone_end, "</", field("name", $.tag_name), repeat(/[^>]/), ">"),
    tag_name: _ => token.immediate(/[A-Za-z][\w:-]*/),

    _tag_attribute: $ =>
      choice(alias($._attribute_in_tag, $.attribute), $._transclusion, token(prec(-2, /[^\s<>]/))),
    _row_attribute: $ =>
      choice($.attribute, $._transclusion, $._tag, token(prec(-2, /[^\s]/))),
    _cell_attribute: $ =>
      choice(alias($._attribute_in_cell, $.attribute), $._transclusion, $._tag, token(prec(-2, /[^\s|]/))),
    attribute: $ => attribute($, $.quoted_value),
    _attribute_in_tag: $ => attribute($, alias($._quoted_in_tag, $.quoted_value)),
    _attribute_in_cell: $ => attribute($, alias($._quoted_in_cell, $.quoted_value)),
    quoted_value: $ => quoted($, ""),
    _quoted_in_tag: $ => quoted($, "", "\n"),
    _quoted_in_cell: $ => quoted($, "|"),
    attribute_name: _ => /[^\s"'<>\/=|{}\[\]!]+/,
  },
});
