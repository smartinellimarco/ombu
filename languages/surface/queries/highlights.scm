(tag_name) @tag

((tag_name) @keyword.directive
  (#any-of? @keyword.directive "#slot" "#template"))

(slot_name) @tag

(component_name
  (module) @type)

(component_name
  (function) @function)

(component_name
  [
    "#"
    "."
  ] @punctuation.delimiter)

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

((block_name) @keyword.control.conditional
  (#not-eq? @keyword.control.conditional "for"))

((block_name) @keyword.control.repeat
  (#eq? @keyword.control.repeat "for"))

; {#for a <- b} {#else} {/for}
((block
  (start_block
    (block_name) @_block)
  (subblock
    (start_subblock
      (block_name) @keyword.control.repeat)))
  (#eq? @_block "for"))

[
  "{"
  "{#"
  "{/"
  "}"
] @punctuation.special

(marker) @operator

[
  "/>"
  "<"
  "</"
  "</:"
  "<:"
  ">"
] @punctuation.bracket
