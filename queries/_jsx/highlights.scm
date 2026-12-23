; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; A tag of the page, or a component

(jsx_opening_element
  name: (identifier) @tag)

(jsx_closing_element
  name: (identifier) @tag)

(jsx_self_closing_element
  name: (identifier) @tag)

(jsx_namespace_name
  (identifier) @tag)

((jsx_opening_element
  name: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((jsx_closing_element
  name: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((jsx_self_closing_element
  name: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(jsx_opening_element
  name: (member_expression
    property: (property_identifier) @constructor))

(jsx_closing_element
  name: (member_expression
    property: (property_identifier) @constructor))

(jsx_self_closing_element
  name: (member_expression
    property: (property_identifier) @constructor))

(jsx_attribute
  (property_identifier) @attribute)

(jsx_attribute
  (jsx_namespace_name
    (identifier) @attribute))

(html_character_reference) @constant.character.escape

(jsx_opening_element
  [
    "<"
    ">"
  ] @punctuation.bracket)

(jsx_closing_element
  [
    "</"
    ">"
  ] @punctuation.bracket)

(jsx_self_closing_element
  [
    "<"
    "/>"
  ] @punctuation.bracket)

(jsx_attribute
  "=" @punctuation.delimiter)

(jsx_expression
  [
    "{"
    "}"
  ] @punctuation.special)
