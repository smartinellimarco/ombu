; Headings
(heading_marker) @markup.heading.marker

(heading1
  (title) @markup.heading.1)

(heading2
  (title) @markup.heading.2)

(heading3
  (title) @markup.heading.3)

(heading4
  (title) @markup.heading.4)

(heading5
  (title) @markup.heading.5)

(heading6
  (title) @markup.heading.6)

; Text
(bold) @markup.bold

(italic) @markup.italic

(underline) @markup.underline

(strikethrough) @markup.strikethrough

[
  (monospace)
  (verbatim)
] @markup.raw.inline

(table_header
  (content) @markup.bold)

(block_quote) @markup.quote

(quote_marker) @punctuation.special

(list_marker) @markup.list.unnumbered

((list_marker) @markup.list.numbered
  (#match? @markup.list.numbered "[.][:;]*$"))

(horizontal_rule) @punctuation.special

[
  (escape)
  (line_break)
] @constant.character.escape

; Links
[
  (reference)
  (url)
] @markup.link.url

((reference) @string.special.path
  (#match? @string.special.path "^image:"))

((url) @string.special.path
  (#match? @string.special.path "^image:"))

(link_label) @markup.link.text

; Macros
(macro_name) @function.macro

(attribute_name) @attribute

[
  (attribute_value)
  (quoted_value)
] @string

"=" @operator

(macro
  name: (macro_name) @_name
  (raw_text) @comment.block
  (#eq? @_name "comment"))

; Signs
[
  "##"
  "**"
  ",,"
  "--"
  "//"
  "^^"
  "__"
] @punctuation.bracket

[
  "(%"
  "((("
  "%)"
  ")))"
  "/}}"
  "[["
  "]]"
  "{{"
  "{{/"
  "{{{"
  "}}"
  "}}}"
] @punctuation.bracket

[
  "!!"
  "!="
  ">>"
  "|"
  "|="
  "||"
] @punctuation.delimiter
