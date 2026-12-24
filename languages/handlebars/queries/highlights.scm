; inherits: _handlebars
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(block_params
  (identifier) @variable.parameter)

; Blocks
(block_start
  (identifier) @function)

(block_end
  name: (identifier) @function)

(raw_start
  (identifier) @function)

(raw_end
  name: (identifier) @function)

((block_end
  name: (identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "if" "unless"))

"else" @keyword.control.conditional

([
  (block_start
    (call_expression
      function: (identifier) @keyword.control.repeat))
  (block_end
    name: (identifier) @keyword.control.repeat)
]
  (#any-of? @keyword.control.repeat "each" "each-in" "foreach"))

([
  (block_end
    name: (identifier) @keyword)
  (mustache
    (identifier) @keyword)
]
  (#any-of? @keyword
    "component" "has-block" "has-block-params" "in-element" "inline" "let" "outlet" "with" "yield"))

(partial
  name: (identifier) @namespace)

(partial
  name: (path_expression
    (identifier) @namespace))

(partial
  name: (string) @namespace)

"as" @keyword.operator

; Signs
(mustache
  [
    "&"
    "*"
  ] @punctuation.special)

(partial
  [
    "*"
    ">"
  ] @punctuation.special)

(block_start
  [
    "#"
    "$"
    "*"
    "<"
    ">"
    "^"
  ] @punctuation.special)

(else_tag
  "^" @punctuation.special)

(block_end
  "/" @punctuation.special)

[
  "{{"
  "{{{"
  "{{{{"
  "{{{{/"
  "{{~"
  "{{~{"
  "}}"
  "}}}"
  "}}}}"
  "}~}}"
  "~}}"
  (set_delimiter)
] @punctuation.special

"|" @punctuation.bracket

(comment) @comment.block
