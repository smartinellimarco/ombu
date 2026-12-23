; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(tag_name) @tag

(slot_name) @tag

(component_name
  (module) @type)

(component_name
  (function) @function)

(component_name
  "." @punctuation.delimiter)

(attribute_name) @attribute

(special_attribute_name) @keyword.directive

(special_attribute
  "=" @operator)

(attribute
  "=" @operator)

[
  (attribute_value)
  (quoted_attribute_value)
] @string

(entity) @constant.character.escape

(doctype) @keyword.directive

[
  "%>"
  "<%"
  "<%="
  "{"
  "}"
] @punctuation.special

[
  "<%%"
  "<%%="
] @constant.character.escape

[
  "/>"
  "<"
  "<!"
  "<:"
  "</"
  "</:"
  ">"
] @punctuation.bracket

(comment) @comment.block
