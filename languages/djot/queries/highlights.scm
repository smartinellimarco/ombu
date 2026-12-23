; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((heading
  marker: (marker) @markup.heading.marker) @markup.heading.1
  (#eq? @markup.heading.marker "# "))

((heading
  marker: (marker) @markup.heading.marker) @markup.heading.2
  (#eq? @markup.heading.marker "## "))

((heading
  marker: (marker) @markup.heading.marker) @markup.heading.3
  (#eq? @markup.heading.marker "### "))

((heading
  marker: (marker) @markup.heading.marker) @markup.heading.4
  (#eq? @markup.heading.marker "#### "))

((heading
  marker: (marker) @markup.heading.marker) @markup.heading.5
  (#eq? @markup.heading.marker "##### "))

((heading
  marker: (marker) @markup.heading.marker) @markup.heading.6
  (#eq? @markup.heading.marker "###### "))

(thematic_break) @punctuation.special

(block_quote) @markup.quote

(block_quote_marker) @punctuation.special

; :::
[
  (div_marker_begin)
  (div_marker_end)
] @punctuation.special

[
  (class)
  (class_name)
] @label

; Lists
[
  (list_marker_dash)
  (list_marker_definition)
  (list_marker_plus)
  (list_marker_star)
] @markup.list.unnumbered

[
  (list_marker_decimal_paren)
  (list_marker_decimal_parens)
  (list_marker_decimal_period)
  (list_marker_lower_alpha_paren)
  (list_marker_lower_alpha_parens)
  (list_marker_lower_alpha_period)
  (list_marker_lower_roman_paren)
  (list_marker_lower_roman_parens)
  (list_marker_lower_roman_period)
  (list_marker_upper_alpha_paren)
  (list_marker_upper_alpha_parens)
  (list_marker_upper_alpha_period)
  (list_marker_upper_roman_paren)
  (list_marker_upper_roman_parens)
  (list_marker_upper_roman_period)
] @markup.list.numbered

(list_marker_task
  (unchecked)) @markup.list.unchecked

(list_marker_task
  (checked)) @markup.list.checked

(list_item
  (term) @markup.bold)

; Tables
(table_header
  (table_cell) @markup.heading)

"|" @punctuation.special

(table_separator) @punctuation.special

(table_caption) @markup.italic

(table_caption
  (marker) @punctuation.special)

; Text
(emphasis) @markup.italic

(strong) @markup.bold

(highlighted) @markup.bold

(insert) @markup.underline

(delete) @markup.strikethrough

(superscript) @string.special.superscript

(subscript) @string.special.subscript

[
  (math)
  (raw_inline)
  (verbatim)
] @markup.raw.inline

(symbol) @string.special.symbol

[
  (backslash_escape)
  (hard_line_break)
] @constant.character.escape

[
  (ellipsis)
  (em_dash)
  (en_dash)
  (quotation_marks)
] @punctuation.special

[
  (delete_begin)
  (delete_end)
  (emphasis_begin)
  (emphasis_end)
  (highlighted_begin)
  (highlighted_end)
  (insert_begin)
  (insert_end)
  (math_marker)
  (math_marker_begin)
  (math_marker_end)
  (raw_inline_marker_begin)
  (raw_inline_marker_end)
  (strong_begin)
  (strong_end)
  (subscript_begin)
  (subscript_end)
  (superscript_begin)
  (superscript_end)
  (verbatim_marker_begin)
  (verbatim_marker_end)
] @punctuation.special

; Code
[
  (code_block)
  (raw_block)
] @markup.raw.block

(frontmatter) @markup.raw.block

[
  (code_block_marker_begin)
  (code_block_marker_end)
  (frontmatter_marker)
  (raw_block_marker_begin)
  (raw_block_marker_end)
] @punctuation.bracket

(language) @label

(language_marker) @punctuation.delimiter

; Links
[
  (collapsed_reference_link
    text: (_) @markup.link.text)
  (full_reference_link
    text: (_) @markup.link.text)
  (inline_link
    text: (_) @markup.link.text)
  (image_description) @markup.link.text
]

[
  (link_label)
  (reference_label)
] @markup.link.label

(collapsed_reference_link
  "[]" @punctuation.bracket)

[
  (autolink)
  (inline_link_destination)
  (link_destination)
] @markup.link.url

[
  (footnote_marker_begin)
  (footnote_marker_end)
] @punctuation.bracket

(link_reference_definition
  ":" @punctuation.delimiter)

; {#id .class key="value"}
(identifier) @label

(key) @attribute

(key_value
  "=" @operator)

(value) @string

[
  "["
  "]"
  "!["
  "{"
  "}"
] @punctuation.bracket

[
  (comment)
  (inline_comment)
] @comment.block

[
  (fixme)
  (note)
  (todo)
] @keyword.directive
