// https://pugjs.org/language/attributes.html
// https://github.com/pugjs/pug/blob/master/packages/pug-lexer/index.js

const code = $ => alias($._to_the_end, $.javascript);

const line = $ => choice(code($), alias($._call, $.helper));

module.exports = grammar({
  name: "pug",

  externals: $ => [
    $._start,
    $._newline,
    $._indent,
    $._dedent,
    $._text_indent,
    // The text after a blank, the one that goes on, the one in `#[ ]`, and the one of a block by lines
    $._first_text,
    $._text,
    $._first_nested_text,
    $._nested_text,
    $._block_text,
    $._plain_text,
    $._line_break,
    $._html_text,
    // Code up to what closes it
    $._braced,
    $._nested_code,
    $._argument,
    $._value,
    $._case_value,
    // The `(` of `+a(b, c)`, and not the one of `+a(b=c)`
    $._arguments_open,
    // What only a mustache reads, of a Jade of Meteor: `a "b"`, `../a`. What it goes over, and a value
    $._call,
    $._each_call,
    $._path,
  ],

  extras: _ => [/\s/],

  word: $ => $.tag_name,

  supertypes: $ => [$._item],

  rules: {
    source_file: $ => seq(optional($._start), repeat($._item)),

    _item: $ =>
      choice(
        $.block_append,
        $.block_definition,
        $.block_prepend,
        $.buffered_code,
        $.case,
        $.comment,
        $.conditional,
        $.doctype,
        $.each,
        $.extends,
        $.filter,
        $.html,
        $.include,
        $.mixin_definition,
        $.mixin_use,
        $.pipe,
        $.tag,
        $.text,
        $.unbuffered_code,
        $.unescaped_buffered_code,
        $.when,
        $.while,
        $.yield,
      ),

    _end: $ => choice($.children, $._newline),

    children: $ => seq($._indent, repeat1($._item), $._dedent),

    // Files

    doctype: $ => seq("doctype", optional(alias($._to_the_end, $.doctype_name)), $._newline),

    extends: $ => seq("extends", alias($._to_the_end, $.filename), $._newline),

    include: $ =>
      seq("include", repeat($._filter_name), alias($._to_the_end, $.filename), $._end),

    yield: $ => seq("yield", $._newline),

    // Blocks and mixins

    block_definition: $ => seq("block", optional($.block_name), $._end),

    block_append: $ => seq(optional("block"), "append", $.block_name, $._end),

    block_prepend: $ => seq(optional("block"), "prepend", $.block_name, $._end),

    block_name: _ => /[^\s(]+/,

    mixin_definition: $ => seq("mixin", $.mixin_name, optional($.parameters), $._end),

    mixin_name: _ => /[a-zA-Z_][\w-]*/,

    parameters: $ => seq("(", optional(seq($.parameter, repeat(seq(",", $.parameter)), optional(","))), ")"),

    parameter: $ =>
      seq(
        optional("..."),
        choice($.identifier, alias($._pattern, $.javascript)),
        optional(seq("=", alias($._argument, $.javascript))),
      ),

    mixin_use: $ =>
      seq("+", choice($.mixin_name, $.interpolation), optional($.arguments), repeat($._attributes), $._body),

    arguments: $ =>
      seq(
        alias($._arguments_open, "("),
        optional(
          seq(
            alias($._argument, $.javascript),
            repeat(seq(",", alias($._argument, $.javascript))),
            optional(","),
          ),
        ),
        ")",
      ),

    // Control

    conditional: $ =>
      seq(choice(seq(optional("else"), choice("if", "unless"), line($)), "else"), $._end),

    case: $ => seq("case", line($), $._end),

    when: $ =>
      seq(choice(seq("when", alias($._case_value, $.javascript)), "default"), choice(seq(":", $._item), $._end)),

    // `each a.b` and `each a "b"` are of Meteor
    each: $ =>
      seq(
        choice("each", "for"),
        choice(
          seq($._variable, optional(seq(",", $._variable)), choice("in", "of"), line($)),
          alias($._each_call, $.helper),
        ),
        $._end,
      ),

    while: $ => seq("while", line($), $._end),

    _variable: $ => choice($.identifier, alias($._pattern, $.javascript)),

    // {a, b}
    _pattern: _ => /\{[^{}]*\}|\[[^\[\]]*\]/,

    identifier: _ => /[a-zA-Z_$][\w$]*/,

    // Code

    unbuffered_code: $ =>
      seq("-", choice(seq(code($), $._end), seq($._text_indent, repeat(alias($._plain_line, $.javascript)), $._dedent), $._newline)),

    buffered_code: $ => seq("=", code($), $._end),

    unescaped_buffered_code: $ => seq("!=", code($), $._end),

    _to_the_end: _ => /[^\s][^\n]*/,

    // Tags

    tag: $ =>
      seq(
        choice($.class, $.id, $.interpolation, $.tag_name),
        repeat($._attributes),
        optional(alias("/", $.self_close_slash)),
        $._body,
      ),

    _attributes: $ => choice($.and_attributes, $.attributes, $.class, $.id),

    _body: $ =>
      choice(
        seq(":", $._item),
        seq(".", choice($.text_block, $._newline)),
        $.buffered_code,
        $.unescaped_buffered_code,
        seq(optional($._first_line), $._end),
      ),

    tag_name: _ => /\w([-:\w]*\w)?/,

    class: _ => /\.[\w-]*[a-zA-Z_][\w-]*/,

    id: _ => /#[\w-]+/,

    // a(b="c", d=e f, (g)="h")
    attributes: $ => seq("(", repeat(choice(",", $.attribute)), ")"),

    attribute: $ =>
      seq(
        choice($.attribute_name, alias($.quoted_attribute_value, $.attribute_name)),
        optional(seq(choice("=", "!="), choice($.quoted_attribute_value, alias($._value, $.javascript), alias($._path, $.helper)))),
      ),

    attribute_name: _ => /([^\s=!,()'"`]|\([^\s=,()'"]*\))+/,

    quoted_attribute_value: $ =>
      choice(
        seq('"', optional(alias(token.immediate(prec(1, /([^"\\]|\\(.|\n))+/)), $.attribute_value)), token.immediate('"')),
        seq("'", optional(alias(token.immediate(prec(1, /([^'\\]|\\(.|\n))+/)), $.attribute_value)), token.immediate("'")),
      ),

    and_attributes: $ => seq("&attributes", "(", alias($._argument, $.javascript), ")"),

    // Text

    pipe: $ =>
      seq("|", optional(choice(seq(alias($._first_text, $.content), optional($._line)), $._line)), $._newline),

    // `{{> a}}` too, with nothing before it
    text: $ =>
      choice(
        seq(".", choice($.text_block, $._newline)),
        seq($.mustache, optional($._line), $._newline),
      ),

    html: $ => seq(alias($._html_text, $.content), optional($._line), $._end),

    _first_line: $ =>
      choice(seq(alias($._first_text, $.content), optional($._line)), seq($._interpolated, optional($._line))),

    _line: $ => repeat1(choice(alias($._text, $.content), $._interpolated)),

    text_block: $ => seq($._text_indent, repeat(choice(alias(choice($._block_text, $._line_break), $.content), $._interpolated)), $._dedent),

    _plain_line: $ => choice($._plain_text, $._line_break),

    _interpolated: $ => choice($.interpolation, $.mustache, $.nested_tag),

    interpolation: $ => seq(choice("#{", "!{"), alias($._braced, $.javascript), "}"),

    // The one of Vue, Angular or Meteor, that is text for Pug
    mustache: _ => /\{\{([^}\n]|\}[^}\n])*\}\}\}?/,

    // #[a(b="c") d], #[- e], #[| f], #[:g h]
    nested_tag: $ =>
      seq(
        "#[",
        choice(
          seq(
            choice(seq("+", $.mixin_name, optional($.arguments)), $.class, $.id, $.tag_name),
            repeat($._attributes),
            optional(choice(seq(choice("!=", "="), alias($._nested_code, $.javascript)), $._first_nested_line)),
          ),
          seq("-", alias($._nested_code, $.javascript)),
          seq("|", optional($._first_nested_line)),
          seq(repeat1($._filter_name), optional($._first_nested_line)),
        ),
        "]",
      ),

    _first_nested_line: $ =>
      choice(
        seq(alias($._first_nested_text, $.content), optional($._nested_line)),
        seq($._interpolated, optional($._nested_line)),
      ),

    _nested_line: $ => repeat1(choice(alias($._nested_text, $.content), $._interpolated)),

    // :a(b=c) d
    filter: $ =>
      seq(
        repeat1($._filter_name),
        choice(
          $._newline,
          seq(alias($._first_text, $.content), $._newline),
          seq($._text_indent, repeat(alias($._plain_line, $.content)), $._dedent),
        ),
      ),

    _filter_name: $ => seq(":", $.filter_name, optional($.attributes)),

    filter_name: _ => /[\w-]+/,

    comment: $ =>
      seq(
        choice("//", "//-"),
        optional($._to_the_end),
        choice($._newline, seq($._text_indent, repeat($._plain_line), $._dedent)),
      ),
  },
});
