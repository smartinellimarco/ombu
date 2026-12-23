(tag_name) @tag

((tag_name) @keyword.control.import
  (#any-of? @keyword.control.import "import" "include"))

(attribute_name) @attribute

((attribute_name) @keyword.control.conditional
  (#any-of? @keyword.control.conditional "wx:elif" "wx:else" "wx:if"))

((attribute_name) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "wx:for" "wx:for-index" "wx:for-item" "wx:key"))

[
  (attribute_value)
  (quoted_attribute_value)
] @string

((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @markup.link.url))
  (#any-of? @_name "href" "src" "url"))

; <button bindtap="submit" capture-catch:tap="stop">
((attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @function))
  (#match? @_name "^(capture-|mut-)?(bind|catch)"))

(entity) @constant.character.escape

(comment) @comment.block

(interpolation) @none

(property_name) @variable.other.member

(spread
  "..." @operator)

[
  "{{"
  "}}"
] @punctuation.special

[
  "</"
  "<"
  ">"
  "/>"
] @punctuation.bracket

[
  ","
  ":"
  "="
] @punctuation.delimiter
