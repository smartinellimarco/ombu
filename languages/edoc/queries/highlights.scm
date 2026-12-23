; From Helix (MPL-2.0).

((section
  (section_marker) @markup.heading.marker
  (section_content) @markup.heading.1)
  (#eq? @markup.heading.marker "=="))

((section
  (section_marker) @markup.heading.marker
  (section_content) @markup.heading.2)
  (#eq? @markup.heading.marker "==="))

((section
  (section_marker) @markup.heading.marker
  (section_content) @markup.heading.3)
  (#eq? @markup.heading.marker "===="))

(tag) @keyword

(parameter) @variable.parameter

(email_address) @markup.link.url

; {@link foo/1}
(macro
  (tag) @function.macro)

(macro
  [
    "{"
    "}"
  ] @punctuation.special)

(macro_escape) @constant.character.escape

(module) @namespace

(function) @function

(type) @type

(arity) @constant.numeric.integer

(expression
  [
    ":"
    "/"
  ] @operator)

(expression
  [
    "("
    ")"
  ] @punctuation.bracket)

; Code
(inline_quote) @markup.raw.inline

(quote_escape) @constant.character.escape

(block_quote) @markup.raw.block

(quote_marker) @punctuation.bracket

(language_identifier) @label

; Tags of HTML
[
  (close_xhtml_tag)
  (open_xhtml_tag)
  (xhtml_tag)
] @tag

(em_xhtml_tag
  (xhtml_tag_content) @markup.italic)

(strong_xhtml_tag
  (xhtml_tag_content) @markup.bold)
