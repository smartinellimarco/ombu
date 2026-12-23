; inherits: go
; From Helix (MPL-2.0).

; templ name(…), css name(), script name(…)
[
  "css"
  "script"
  "templ"
] @keyword.storage.type

[
  (component_declaration
    name: (_) @function)
  (css_declaration
    name: (_) @function)
  (script_declaration
    name: (_) @function)
]

; @name(…), @package.name(…)
(component_import
  "@" @punctuation.special)

(component_import
  package: (_) @namespace)

(component_import
  name: (_) @function)

; { x }, {{ x := 1 }}, {! x }
(component_children_expression) @variable.builtin

[
  (component_render
    [
      "{!"
      "}"
    ] @punctuation.special)
  (expression
    [
      "{"
      "}"
    ] @punctuation.special)
  (rawgo_block
    [
      "{{"
      "}}"
    ] @punctuation.special)
  (spread_attributes
    [
      "{"
      "}"
    ] @punctuation.special)
]

; Elements
(element_identifier) @tag

[
  (script_tag_end)
  (script_tag_start)
  (style_tag_end)
  (style_tag_start)
] @tag

(attribute_name) @attribute

[
  (attribute_value)
  (quoted_attribute_value)
] @string

((attribute
  name: (attribute_name) @_name
  value: (quoted_attribute_value
    (attribute_value) @markup.link.url))
  (#any-of? @_name "action" "href" "src"))

(attribute
  "=" @punctuation.delimiter)

[
  (self_closing_tag
    [
      "/>"
      "<"
    ] @punctuation.bracket)
  (tag_end
    [
      "</"
      ">"
    ] @punctuation.bracket)
  (tag_start
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

(doctype) @keyword.directive

(element_comment) @comment.block

; What the tags say of their text
((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.heading.1)
  (#eq? @_tag "h1"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.heading.2)
  (#eq? @_tag "h2"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.heading.3)
  (#eq? @_tag "h3"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.heading.4)
  (#eq? @_tag "h4"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.heading.5)
  (#eq? @_tag "h5"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.heading.6)
  (#eq? @_tag "h6"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.link.text)
  (#eq? @_tag "a"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.bold)
  (#any-of? @_tag "b" "strong"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.italic)
  (#any-of? @_tag "em" "i"))

((element
  (tag_start
    name: (_) @_tag)
  (element_text) @markup.strikethrough)
  (#any-of? @_tag "del" "s"))

; css
(css_property
  name: (_) @variable.other.member)

(css_property
  value: (css_property_value) @string)
