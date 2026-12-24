; inherits: _html

; <extend template="base.shtml">, <super>, <ctx>
((tag_name) @keyword.directive
  (#any-of? @keyword.directive "ctx" "extend" "super"))

((element
  (start_tag
    (tag_name) @_tag
    (attribute
      (attribute_name) @_name
      (quoted_attribute_value
        (attribute_value) @string.special.path))))
  (#eq? @_tag "extend")
  (#eq? @_name "template"))

; <a :if="$page.first">
((attribute_name) @keyword.control.conditional
  (#eq? @keyword.control.conditional ":if"))

((attribute_name) @keyword.control.repeat
  (#eq? @keyword.control.repeat ":loop"))

((attribute_name) @keyword.directive
  (#any-of? @keyword.directive ":html" ":text"))

; Scripty
(variable) @variable

((variable) @variable.builtin
  (#any-of? @variable.builtin "$build" "$ctx" "$i18n" "$if" "$loop" "$page" "$site"))

(field
  name: (identifier) @variable.other.member)

(call
  method: (identifier) @function.method)

(string) @string

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  ","
  "."
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket
