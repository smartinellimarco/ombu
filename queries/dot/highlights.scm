; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(id
  (identifier) @variable)

(string_literal) @string

(number_literal) @constant.numeric

(source_file
  id: (id
    (_) @namespace))

(subgraph
  id: (id
    (_) @namespace))

(attribute
  name: (id
    (_) @attribute))

(port
  (id
    (_) @variable.other.member))

; Values
(attribute
  value: (id
    (identifier) @constant))

((attribute
  value: (id
    (identifier) @constant.builtin.boolean))
  (#any-of? @constant.builtin.boolean "false" "true"))

(html_string
  [
    "<"
    ">"
  ] @punctuation.special)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

(preproc) @keyword.directive

; Keywords
[
  "digraph"
  "edge"
  "graph"
  "node"
  "subgraph"
] @keyword.storage.type

"strict" @keyword.storage.modifier

; Signs
[
  (edgeop)
  (operator)
] @operator

[
  ","
  ";"
] @punctuation.delimiter

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
