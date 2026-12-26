; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

; A block of the file is a keyword, and one inside it the type of what it says
(block
  .
  (identifier) @keyword)

(block
  (body
    (block
      .
      (identifier) @type)))

(object
  (block
    .
    (identifier) @type))

(block
  (identifier)
  (identifier) @label)

(attribute
  (identifier) @variable.other.member)

(object_elem
  key: (expression
    (variable_expr
      (identifier) @variable.other.member)))

(get_attr
  (identifier) @variable.other.member)

(for_intro
  (identifier) @variable.parameter)

((variable_expr
  (identifier) @variable.builtin)
  (#any-of? @variable.builtin
    "count" "data" "each" "local" "module" "path" "self" "terraform" "var"))

(function_call
  (identifier) @function)

((attribute
  (identifier) @_name
  (expression
    [
      (function_call
        (identifier) @type.builtin)
      (variable_expr
        (identifier) @type.builtin)
    ]))
  (#eq? @_name "type")
  (#any-of? @type.builtin "any" "bool" "list" "map" "number" "object" "set" "string" "tuple"))

((variable_expr
  (identifier) @type.builtin)
  (#any-of? @type.builtin "any" "bool" "number" "string"))

(numeric_lit) @constant.numeric

(bool_lit) @constant.builtin.boolean

(null_lit) @constant.builtin

[
  (quoted_template_end)
  (quoted_template_start)
  (template_literal)
] @string

[
  (heredoc_identifier)
  (heredoc_start)
] @label

[
  (strip_marker)
  (template_directive_end)
  (template_directive_start)
  (template_interpolation_end)
  (template_interpolation_start)
] @punctuation.special

[
  "else"
  "endif"
  "if"
] @keyword.control.conditional

[
  "endfor"
  "for"
  "in"
] @keyword.control.repeat

[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "?"
  "||"
  (ellipsis)
] @operator

(conditional
  ":" @operator)

[
  ","
  "."
  ".*"
  ":"
  "[*]"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  (block_end)
  (block_start)
  (object_end)
  (object_start)
  (tuple_end)
  (tuple_start)
] @punctuation.bracket
