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

(hash_pair
  key: (identifier) @variable.parameter)

; Helpers
(call_expression
  function: (identifier) @function)

(call_expression
  function: (path_expression
    (identifier) @function
    .))

((call_expression
  function: (identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "if" "unless"))

((call_expression
  function: (identifier) @keyword)
  (#any-of? @keyword
    "component" "has-block" "has-block-params" "in-element" "inline" "let" "outlet" "with" "yield"))

; Literals
(string) @string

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

; Signs
"=" @operator

[
  "."
  ".."
  ".#"
  "/"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket
