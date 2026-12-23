; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(code_span) @markup.raw.inline

(emphasis) @markup.italic

(strong_emphasis) @markup.bold

(strikethrough) @markup.strikethrough

[
  (image_description)
  (link_text)
] @markup.link.text

(link_label) @markup.link.label

(link_title) @string

[
  (email_autolink)
  (link_destination)
  (uri_autolink)
] @markup.link.url

[
  (backslash_escape)
  (entity_reference)
  (hard_line_break)
  (numeric_character_reference)
] @constant.character.escape

(latex_block) @markup.raw.inline

[
  (code_span_delimiter)
  (emphasis_delimiter)
  (latex_span_delimiter)
] @punctuation.bracket

(image
  "!" @punctuation.special)

(image
  [
    "("
    ")"
    "["
    "]"
  ] @punctuation.bracket)

(inline_link
  [
    "("
    ")"
    "["
    "]"
  ] @punctuation.bracket)

[
  (collapsed_reference_link)
  (full_reference_link)
  (shortcut_link)
] @markup.link.text

(collapsed_reference_link
  [
    "["
    "]"
  ] @punctuation.bracket)

(full_reference_link
  [
    "["
    "]"
  ] @punctuation.bracket)

(shortcut_link
  [
    "["
    "]"
  ] @punctuation.bracket)
