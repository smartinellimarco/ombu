; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(path_expression
  "."
  (identifier) @variable.other.member)

(path_expression
  ".#"
  (identifier) @variable.other.member)

(path_expression
  "/"
  (identifier) @variable.other.member)

(this) @variable.builtin

(data) @variable.parameter

((data) @variable.builtin
  (#any-of? @variable.builtin
    "@first" "@index" "@key" "@last" "@level" "@partial-block" "@root"))

(block_params
  (identifier) @variable.parameter)

(hash_pair
  key: (identifier) @variable.parameter)

; Helpers and blocks
(call_expression
  function: (identifier) @function)

(call_expression
  function: (path_expression
    (identifier) @function
    .))

(block_start
  (identifier) @function)

(block_start
  (call_expression
    function: (identifier) @function))

(block_end
  name: (identifier) @function)

(raw_start
  (identifier) @function)

(raw_end
  name: (identifier) @function)

([
  (block_start
    (call_expression
      function: (identifier) @keyword.control.conditional))
  (block_end
    name: (identifier) @keyword.control.conditional)
  (call_expression
    function: (identifier) @keyword.control.conditional)
]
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
  (block_start
    (call_expression
      function: (identifier) @keyword))
  (block_end
    name: (identifier) @keyword)
  (call_expression
    function: (identifier) @keyword)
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

; Literals
(string) @string

(partial
  name: (string) @namespace)

(escape_sequence) @constant.character.escape

((number) @constant.numeric.integer
  (#not-match? @constant.numeric.integer "[.]"))

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean) @constant.builtin.boolean

[
  (null)
  (undefined)
] @constant.builtin

"as" @keyword.operator

; Signs
"=" @operator

[
  "."
  ".#"
  "/"
] @punctuation.delimiter

[
  "."
  ".."
] @punctuation.delimiter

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

[
  "("
  ")"
  "|"
] @punctuation.bracket

(comment) @comment.block
