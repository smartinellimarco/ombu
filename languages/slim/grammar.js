// https://github.com/slim-template/slim#readme
// A line is a tag, some code, a text or an engine, and the deeper ones under it are inside of it.
const RAW_ENGINES = ["coffee", "less", "ruby", "sass", "scss"];

const ENGINES = [
  "asciidoc", "builder", "creole", "css", "erb", "haml", "javascript", "liquid", "markdown", "nokogiri", "opal", "org",
  "rdoc", "textile", "typescript",
];

module.exports = grammar({
  name: "slim",

  externals: $ => [
    $._newline,
    $._indent,
    $._dedent,
    $._text_break,
    $.attribute_name,
    $._boolean_name,
    $._tag_text,
    $._text,
    $._html_start,
    $._quoted_text,
    $._single_quoted_text,
    $._ruby_line,
    $._ruby,
    $._ruby_value,
    $._interpolated,
    $._comment_text,
    $._engine_text,
    $._raw_engine_text,
    $._error,
  ],

  extras: _ => [/\s/],

  rules: {
    source_file: $ => seq(optional($.front_matter), repeat($._line)),

    front_matter: _ => token(seq("---", /\r?\n/, /([^-]|-[^-]|--[^-])*/, "---")),

    _line: $ =>
      choice($.doctype, $.tag, $.output, $.control, $.text_block, $.html_line, $.comment, $.embedded),

    _end: $ => choice($._newline, $.block),

    block: $ => seq($._indent, repeat1($._line), $._dedent),

    doctype: $ => seq(token(prec(2, "doctype")), optional(alias($._text, $.doctype_name)), $._newline),

    // Tags

    tag: $ =>
      seq(
        choice(seq($.tag_name, repeat($._shortcut)), repeat1($._shortcut), $.splat),
        optional(alias(token.immediate(/<>?|><?/), $.whitespace_control)),
        optional(choice($.attributes, repeat1(choice($.attribute, $.splat)))),
        choice(
          seq(token.immediate(":"), alias($._inline_tag, $.block)),
          seq(optional(choice($._first_text, alias($._tag_output, $.output), "/")), $._end),
        ),
      ),

    _inline_tag: $ => choice($.tag, $.embedded),

    tag_name: $ => choice(/\w+([:-]+\w+)*/, $._engine_name),

    _shortcut: $ => choice($.class, $.id, $.shortcut),

    class: _ => token(seq(".", /[\w-]+(\/\d+|:[\w-]+)*/)),

    id: _ => token(seq("#", /[\w-]+(\/\d+|:[\w-]+)*/)),

    // The ones a project adds, as `@role`
    shortcut: _ => token(seq(/[@&%^~+?!$]/, /[\w-]+/)),

    splat: $ => seq("*", alias($._ruby_value, $.ruby)),

    attributes: $ =>
      choice(
        seq("(", repeat($._wrapped_attribute), ")"),
        seq("[", repeat($._wrapped_attribute), "]"),
        seq("{", repeat($._wrapped_attribute), "}"),
      ),

    _wrapped_attribute: $ =>
      choice($.attribute, alias($._boolean_attribute, $.attribute), $.splat),

    _boolean_attribute: $ => alias($._boolean_name, $.attribute_name),

    attribute: $ =>
      seq($.attribute_name, choice("=", "=="), choice($.quoted_attribute_value, alias($._ruby_value, $.ruby))),

    quoted_attribute_value: $ =>
      choice(
        seq('"', repeat(choice(alias($._quoted_text, $.attribute_value), $.interpolation)), token.immediate('"')),
        seq(
          "'",
          repeat(choice(alias($._single_quoted_text, $.attribute_value), $.interpolation)),
          token.immediate("'"),
        ),
      ),

    // Text

    text_block: $ => seq(choice("|", "'", "|<", "|>", "'<", "'>"), optional($._texts), repeat($._more_text), $._newline),

    _first_text: $ =>
      seq(choice(alias($._tag_text, $.text), $.interpolation), optional($._texts), repeat($._more_text)),

    _more_text: $ => seq($._text_break, $._texts),

    _texts: $ => repeat1(choice(alias($._text, $.text), $.interpolation)),

    interpolation: $ =>
      choice(
        seq("#{", optional(alias($._interpolated, $.ruby)), "}"),
        seq("#{{", optional(alias($._interpolated, $.ruby)), "}}"),
      ),

    html_line: $ =>
      seq(
        alias($._html_start, $.html),
        repeat(choice(alias($._text, $.html), $.interpolation)),
        $._end,
      ),

    // Code

    control: $ => seq("-", $._code, $._end),

    output: $ => seq($._output_sign, $._code, $._end),

    _tag_output: $ => seq($._output_sign, $._code),

    _output_sign: _ => choice("=", "=<", "=>", "=<>", "==", "==<", "==>", "==<>"),

    _code: $ =>
      choice(
        seq(alias($._ruby_line, $.ruby), optional($.block_start)),
        seq(choice("case", "elsif", "if", "rescue", "unless", "until", "when", "while"), optional(alias($._ruby, $.ruby)), optional("do")),
        seq("for", $.parameters, "in", alias($._ruby, $.ruby), optional("do")),
        seq(choice("begin", "else", "ensure"), optional(alias($._ruby, $.ruby))),
      ),

    // = form_for @entry do |f|
    block_start: $ => seq("do", optional(seq("|", $.parameters, "|"))),

    parameters: $ => repeat1(choice($.identifier, ",", "(", ")", "*", "**", "&", ":", "=", $.literal)),

    identifier: _ => /[\p{L}_][\p{L}\p{N}_]*/,

    literal: _ => /\d+|"[^"]*"|'[^']*'/,

    // Comments and engines

    comment: $ => seq(choice("/", "/!"), optional(alias($._comment_text, $.comment_text)), $._newline),

    embedded: $ =>
      seq(
        choice(
          seq(
            alias($._engine_name, $.engine),
            token.immediate(prec(1, ":")),
            repeat(choice(alias($._engine_text, $.engine_text), $.interpolation)),
          ),
          seq(
            alias($._raw_engine_name, $.engine),
            token.immediate(prec(1, ":")),
            optional(alias($._raw_engine_text, $.engine_text)),
          ),
        ),
        $._newline,
      ),

    _engine_name: _ => token(prec(1, choice(...ENGINES))),

    _raw_engine_name: _ => token(prec(1, choice(...RAW_ENGINES))),
  },
});
