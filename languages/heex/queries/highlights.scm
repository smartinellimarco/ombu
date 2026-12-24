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

((special_attribute_name) @keyword.control.conditional
  (#eq? @keyword.control.conditional ":if"))

((special_attribute_name) @keyword.control.repeat
  (#eq? @keyword.control.repeat ":for"))

(attribute
  "=" @operator)

(special_attribute
  "=" @operator)

[
  (attribute_value)
  (quoted_attribute_value)
] @string

(entity) @constant.character.escape

(doctype) @keyword.directive

(comment) @comment.block

[
  "%>"
  "<%"
  "<%/"
  "<%="
  "<%|"
  "{"
  "}"
] @punctuation.special

[
  "/>"
  "<"
  "</"
  "</:"
  "<:"
  ">"
] @punctuation.bracket
