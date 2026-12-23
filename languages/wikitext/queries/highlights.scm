; From Helix (MPL-2.0).

(heading1
  (heading_marker) @markup.heading.marker)

(heading1
  (text) @markup.heading.1)

(heading2
  (heading_marker) @markup.heading.marker)

(heading2
  (text) @markup.heading.2)

(heading3
  (heading_marker) @markup.heading.marker)

(heading3
  (text) @markup.heading.3)

(heading4
  (heading_marker) @markup.heading.marker)

(heading4
  (text) @markup.heading.4)

(heading5
  (heading_marker) @markup.heading.marker)

(heading5
  (text) @markup.heading.5)

(heading6
  (heading_marker) @markup.heading.marker)

(heading6
  (text) @markup.heading.6)

; Text
(bold) @markup.bold

(italic) @markup.italic

(bold_italic) @markup.bold

[
  (tablecaption
    (content) @markup.bold)
  (table_header_block
    (content) @markup.bold)
  (table_header_inline
    (content) @markup.bold)
]

(unordered_list_item
  (list_marker) @markup.list.unnumbered)

(ordered_list_item
  (list_marker) @markup.list.numbered)

[
  (definition_data
    (list_marker) @markup.list.unnumbered)
  (definition_list_item
    (list_marker) @markup.list.unnumbered)
]

[
  (preformatted_line)
  (raw_text)
] @markup.raw.block

(horizontal_rule) @punctuation.special

(entity) @constant.character.escape

; Links
[
  (url)
  (url_bare)
  (wikilink_page)
] @markup.link.url

(external_link
  (page_name_segment) @markup.link.text)

(wikilink
  display: (page_name_segment) @markup.link.text)

[
  (filename)
  (gallery_filename)
] @string.special.path

[
  (file_alignment_token)
  (file_alt_token)
  (file_format_token)
  (file_link_token)
  (file_size_token)
] @attribute

(redirect
  [
    "#REDIRECT"
    "#Redirect"
    "#redirect"
  ] @keyword.directive)

; Templates
(template_name) @function

(template_param_name) @variable.parameter

[
  (function_prefix)
  (parser_function_name)
  (template_name_hash)
] @function.builtin

(magic_word) @variable.builtin

[
  (current_date)
  (user_signature)
  (user_signature_with_date)
] @variable.builtin

; Tags
(html_tag_name) @tag

(html_attribute_name) @attribute

(html_attribute_value) @string

[
  (html_tag_close)
  (html_tag_open)
  (html_void_tag)
] @tag

[
  "</syntaxhighlight>"
  "<syntaxhighlight"
  "gallery"
  "math"
  "nowiki"
  "pre"
] @tag

"lang" @attribute

(code_language) @string

; Signs
[
  "''"
  "'''"
  "'''''"
] @punctuation.bracket

[
  "/>"
  "<"
  "</"
  ">"
  "["
  "[["
  "]"
  "]]"
  "{{"
  "{|"
  "|}"
  "}}"
] @punctuation.bracket

[
  "!"
  "!!"
  "|"
  "|+"
  "|-"
  "||"
  (function_delimiter)
  (template_name_colon)
] @punctuation.delimiter

"=" @operator

(comment) @comment.block
