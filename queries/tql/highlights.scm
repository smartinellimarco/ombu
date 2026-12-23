; From Helix (MPL-2.0).

(identifier) @variable

; Names
(dollar_var) @variable

(let_statement
  name: (dollar_var) @variable)

(field_selector
  (identifier) @variable.other.member)

(record_field
  key: (identifier) @variable.other.member)

(meta_selector) @variable.builtin

(lambda_expression
  parameter: (identifier) @variable.parameter)

(call_argument
  (assignment
    left: (selector
      (field_selector
        (identifier) @variable.parameter))))

; Operators and functions
(invocation
  operator: (entity
    (identifier) @function))

(call_expression
  (entity
    (identifier) @function))

(call_expression
  method: (entity
    (identifier) @function.method))

; Keywords
"let" @keyword.storage.type

"move" @keyword.operator

[
  "and"
  "in"
  "not"
  "or"
] @keyword.operator

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

(binary_expression
  "else" @keyword.operator)

[
  "this"
  (wildcard_pattern)
  "_"
] @variable.builtin

; Literals
[
  (string)
  (format_expr)
] @string

(record_field
  key: (string) @variable.other.member)

[
  (number)
  (time)
  (duration)
] @constant.numeric

[
  (ip)
  (subnet)
] @constant.numeric

[
  "false"
  "true"
] @constant.builtin.boolean

"null" @constant.builtin

; Signs
[
  "!="
  "*"
  "+"
  "-"
  "..."
  ".."
  "/"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "?"
  "|"
] @operator

[
  ","
  "."
  ".?"
  ":"
  "::"
] @punctuation.delimiter

[
  "{{"
  "}}"
] @constant.character.escape

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(format_replacement
  [
    "{"
    "}"
  ] @punctuation.special)

[
  (frontmatter_close)
  (frontmatter_open)
] @punctuation.special

(comment) @comment.line
