// https://www.xwiki.org/xwiki/bin/view/Documentation/UserGuide/Features/XWikiSyntax/
// https://github.com/xwiki/xwiki-rendering/blob/master/xwiki-rendering-wikimodel/src/main/javacc/XWiki21Scanner.jj
const heading = ($, mark, sign) =>
  prec.right(
    seq(
      mark,
      alias(sign, $.heading_marker),
      optional(field("title", $.title)),
      optional(seq($._heading_end, alias(/=+/, $.heading_marker))),
      optional($._newline),
    ),
  );

const section = ($, title, ...inner) =>
  prec.right(seq(title, repeat(choice($._block, ...inner.map(it => alias(it, $.section))))));

// What a format has goes on until it is said again, or to the end of its paragraph
const format = ($, mark, sign) =>
  prec.right(
    seq(
      mark,
      sign,
      repeat(choice($._inline, $._soft_break)),
      optional(choice(seq($._format_end, sign), $._format_cut)),
    ),
  );

// a="b" c=d, up to the end of what has them, which differs
const ENDS = { parameters: "%)", link: "]]", void: "/}", macro: "}}" };

const attributes = ($, place) =>
  repeat(choice(alias($[`_${place}_attribute`], $.attribute), token(prec(-2, /[^\s]/)), "\n"));

const attribute_rules = Object.entries(ENDS).map(([place, [first, last]]) => {
  const free = signs => `([^${signs}~\\${first}]|~[\\s\\S]|\\${first}[^${signs}\\${last}])+`;
  const quoted = ($, quote) =>
    seq(quote, optional(alias(new RegExp(free(quote)), $.attribute_text)), optional(quote));

  return {
    [`_${place}_attribute`]: $ =>
      prec.right(
        seq(
          field("name", $.attribute_name),
          optional(
            seq(
              "=",
              optional(
                field(
                  "value",
                  choice(
                    alias($[`_${place}_quoted`], $.quoted_value),
                    alias(new RegExp(free("\\s\"'")), $.attribute_value),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    [`_${place}_quoted`]: $ => prec.right(choice(quoted($, '"'), quoted($, "'"))),
  };
});

module.exports = grammar({
  name: "xwiki",

  // Anything is right in a wiki: what opens and never closes is text. The scanner looks for the end of
  // each thing, and says what it is with a mark of no width before it.
  externals: $ => [
    $._newline,
    $._soft_break,
    $._plain,
    $._literal,
    $._heading1,
    $._heading2,
    $._heading3,
    $._heading4,
    $._heading5,
    $._heading6,
    $._heading_end,
    $._list_item,
    $._rule,
    $._quote,
    $._cell,
    $._header,
    $._bold,
    $._italic,
    $._underline,
    $._strikethrough,
    $._monospace,
    $._superscript,
    $._subscript,
    $._format_end,
    $._format_cut,
    $._group,
    $._group_end,
    $._parameters,
    $._row_parameters,
    $._link,
    $._labeled_link,
    $._label_end,
    $._link_end,
    $.reference,
    $._verbatim,
    $._macro,
    $._raw_macro,
    $._cut_macro,
    $._void_macro,
    $._lone_macro,
    $._macro_end,
    $.raw_text,
    $.url,
    $.escape,
    $.line_break,
  ],

  extras: _ => [/[ \t\r]/],

  rules: {
    document: $ =>
      seq(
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
    heading6: $ => heading($, $._heading6, /=======*/),
    _heading: $ =>
      choice($.heading1, $.heading2, $.heading3, $.heading4, $.heading5, $.heading6),
    title: $ => prec.right(repeat1($._inline)),

    _block: $ =>
      choice($.paragraph, $.list, $.table, $.block_quote, $.horizontal_rule, $._newline),

    // What is inside of something else, which has no paragraphs of its own
    _content: $ =>
      choice(
        $._inline,
        $.list,
        $.table,
        $.block_quote,
        $._heading,
        $.horizontal_rule,
        $._newline,
      ),

    paragraph: $ => prec.right(repeat1($._line)),
    _line: $ => prec.right(seq(repeat1($._inline), optional($._newline))),

    horizontal_rule: $ => seq($._rule, /-+/),

    // * a
    // *1. b
    // ; term
    // : what it is
    list: $ => prec.right(repeat1($.list_item)),
    list_item: $ =>
      prec.right(
        seq(
          $._list_item,
          alias(/[*1]+\.?[:;]*|[:;]+/, $.list_marker),
          repeat($._inline),
          optional($._newline),
        ),
      ),

    // > a
    // >> b
    block_quote: $ => prec.right(repeat1($.quote_line)),
    quote_line: $ =>
      prec.right(
        seq($._quote, alias(/>+/, $.quote_marker), repeat($._inline), optional($._newline)),
      ),

    // |=a|=b
    // |c|(% style="color: red" %)d
    table: $ => prec.right(repeat1($.table_row)),
    table_row: $ =>
      prec.right(
        seq(
          optional(alias($._row_parameters_node, $.parameters)),
          repeat1(choice($.table_header, $.table_cell)),
          optional($._newline),
        ),
      ),
    table_header: $ => prec.right(seq($._header, choice("|=", "!="), optional($.content))),
    table_cell: $ => prec.right(seq($._cell, choice("|", "!!"), optional($.content))),
    content: $ => prec.right(repeat1(choice($._inline, $._soft_break))),

    _inline: $ =>
      choice(
        $.text,
        $.bold,
        $.italic,
        $.underline,
        $.strikethrough,
        $.monospace,
        $.superscript,
        $.subscript,
        $.link,
        $.url,
        $.group,
        $.parameters,
        $.verbatim,
        $.macro,
        $.escape,
        $.line_break,
      ),

    text: $ => prec.right(repeat1(choice($._plain, seq($._literal, /./)))),

    bold: $ => format($, $._bold, "**"),
    italic: $ => format($, $._italic, "//"),
    underline: $ => format($, $._underline, "__"),
    strikethrough: $ => format($, $._strikethrough, "--"),
    monospace: $ => format($, $._monospace, "##"),
    superscript: $ => format($, $._superscript, "^^"),
    subscript: $ => format($, $._subscript, ",,"),

    // A document inside of another: (((a)))
    group: $ =>
      prec.right(
        seq(
          alias($._group, "((("),
          repeat($._content),
          optional(alias($._group_end, ")))")),
        ),
      ),

    // (% style="color: red" %)
    parameters: $ => seq($._parameters, "(%", attributes($, "parameters"), "%)"),
    _row_parameters_node: $ => seq($._row_parameters, "(%", attributes($, "parameters"), "%)"),

    // [[label>>reference||rel="a"]]
    link: $ =>
      seq(
        choice(
          seq($._link, "[["),
          seq(
            $._labeled_link,
            "[[",
            optional(field("label", $.link_label)),
            alias($._label_end, ">>"),
          ),
        ),
        optional(field("target", $.reference)),
        optional(seq("||", attributes($, "link"))),
        alias($._link_end, "]]"),
      ),
    link_label: $ => repeat1(choice($._inline, $._soft_break)),

    // {{{**a**}}}
    verbatim: $ => seq($._verbatim, "{{{", optional($.raw_text), "}}}"),

    // {{code language="java"}}a{{/code}}
    macro: $ =>
      choice(
        seq($._void_macro, $._macro_name, attributes($, "void"), "/}}"),
        seq($._lone_macro, $._macro_name, attributes($, "macro"), "}}"),
        seq($._cut_macro, $._macro_name, attributes($, "macro"), "}}", $.raw_text),
        seq(
          choice(
            seq($._macro, $._macro_name, attributes($, "macro"), "}}", repeat($._content)),
            seq($._raw_macro, $._macro_name, attributes($, "macro"), "}}", optional($.raw_text)),
          ),
          $._macro_end,
          "{{/",
          $.macro_name,
          "}}",
        ),
      ),
    _macro_name: $ => seq("{{", field("name", $.macro_name)),
    macro_name: _ => /[^\s!-\/:-@\[-`{-~]+([-_.:][^\s!-\/:-@\[-`{-~]+)*/,

    ...Object.assign({}, ...attribute_rules),
    attribute_name: _ => /[^\s="'~%|\]}\/]+/,
  },
});
