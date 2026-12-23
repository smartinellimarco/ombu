; From nvim-treesitter (Apache-2.0).

; Elements
(simple_element
  type: (_) @type)

(bin
  type: (_) @type)

; What a pipeline calls `name=mux` is `mux.` after
(reference
  element: (_) @variable)

(reference
  pad: (_) @variable.other.member)

; Media types: video/x-raw
(cap
  (identifier) @string.special)

(cap
  "/" @string.special)

; Properties
(property
  key: (identifier) @variable.other.member)

[
  (string_literal)
  (value)
] @string

((value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^-?(0[xX][0-9a-fA-F]+|[0-9]+)$"))

((value) @constant.numeric.float
  (#match? @constant.numeric.float "^-?[0-9]*[.][0-9]+$"))

((value) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^(?i)(true|false)$"))

((property
  key: (identifier) @_key
  value: (value) @variable)
  (#eq? @_key "name"))

((property
  key: (identifier) @_key
  value: (value) @string.special.path)
  (#eq? @_key "location"))

((property
  key: (identifier) @_key
  value: (value) @string.special.url)
  (#any-of? @_key "uri" "url"))

; Signs
[
  "!"
  "="
] @operator

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(string_literal) @string

(escape_sequence) @constant.character.escape
