; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(tag_name) @tag

((tag_name) @constructor
  (#match? @constructor "^[A-Z]"))

((tag_name) @tag
  (#match? @tag "^:"))

(attribute_name) @attribute

; Names
[
  (mustache_statement
    (identifier) @variable)
  (path_expression
    .
    (identifier) @variable)
  (helper_invocation
    argument: (identifier) @variable)
  (hash_pair
    value: (identifier) @variable)
  (block_statement_start
    argument: (identifier) @variable)
]

(path_expression
  (_)
  (identifier) @variable.other.member)

((identifier) @variable.builtin
  (#eq? @variable.builtin "this"))

(block_params
  (identifier) @variable.parameter)

(hash_pair
  key: (identifier) @variable.parameter)

; Helpers and blocks
[
  (helper_invocation
    helper: (identifier) @function)
  (helper_invocation
    helper: (path_expression
      (identifier) @function
      .))
]

[
  (block_statement_start
    path: (identifier) @function)
  (block_statement_end
    path: (identifier) @function)
]

((identifier) @keyword.control.conditional
  (#any-of? @keyword.control.conditional "else" "if" "unless"))

([
  (block_statement_start
    path: (identifier) @keyword.control.repeat)
  (block_statement_end
    path: (identifier) @keyword.control.repeat)
]
  (#any-of? @keyword.control.repeat "each" "each-in"))

([
  (block_statement_start
    path: (identifier) @keyword)
  (block_statement_end
    path: (identifier) @keyword)
  (helper_invocation
    helper: (identifier) @keyword)
  (mustache_statement
    (identifier) @keyword)
]
  (#any-of? @keyword "component" "has-block" "has-block-params" "in-element" "let" "outlet" "yield"))

; Literals
[
  (string_literal)
  (concat_statement)
] @string

(number_literal) @constant.numeric.integer

((number_literal) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean_literal) @constant.builtin.boolean

"as" @keyword.operator

; Signs
"=" @operator

"." @punctuation.delimiter

[
  "{{"
  "{{#"
  "{{/"
  "{{~"
  "{{~#"
  "{{~/"
  "}}"
  "~}}"
] @punctuation.special

[
  "("
  ")"
  "</"
  "/>"
  "<"
  ">"
  "|"
] @punctuation.bracket

(comment_statement) @comment.block
