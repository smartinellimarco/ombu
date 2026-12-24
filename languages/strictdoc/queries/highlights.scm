; The parts of a document
[
  (closing)
  (opening)
] @markup.heading

(node
  [
    "["
    "]"
  ] @markup.heading)

(node
  type: (node_type) @markup.heading)

; Fields
(field_name) @variable.other.member

(value) @string

((field
  name: (field_name) @_name
  value: (value) @constant.builtin)
  (#any-of? @_name "MARKUP" "NODE_IN_TOC" "REQUIREMENT_IN_TOC" "REQUIREMENT_STYLE" "VIEW_STYLE"))

((field
  name: (field_name) @_name
  value: (value) @markup.heading)
  (#eq? @_name "TITLE"))

; What a grammar defines is the name of a field
(item
  .
  ((field
    name: (field_name) @_name
    value: (value) @variable.other.member)
    (#eq? @_name "TITLE")))

((field
  name: (field_name) @_name
  value: (value) @string.special.symbol)
  (#any-of? @_name "MID" "UID" "VALUE"))

((field
  name: (field_name) @_name
  value: (value) @string.special.path)
  (#any-of? @_name "FILE" "IMPORT_FROM_FILE" "PATH"))

((field
  name: (field_name) @_name
  value: (value) @type)
  (#any-of? @_name "OBJECT_TYPE" "ROLE" "TAG" "TYPE"))

((value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+$"))

((value) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "Off" "On" "True"))

((value) @constant.builtin
  (#eq? @constant.builtin "None"))

(choice_type) @type

(option) @type.enum.variant

; Text
[
  "<<<"
  ">>>"
] @punctuation.special

(anchor
  name: (identifier) @label)

(title) @markup.link.text

(link
  target: (identifier) @markup.link.url)

[
  "[ANCHOR:"
  "[LINK:"
] @keyword

(anchor
  "]" @keyword)

(link
  "]" @keyword)

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

"-" @markup.list.unnumbered
