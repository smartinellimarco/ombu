; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(variable
  "$" @variable)

; Types
(builtin_type) @type.builtin

((identifier) @type
  (#match? @type "^[A-Z]"))

[
  (composite_type
    .
    (identifier) @type)
  (parameter
    .
    (identifier) @type)
  (type_declaration
    (class_identifier
      (identifier) @type
      .))
  (parameter
    .
    (class_identifier
      (identifier) @type
      .))
]

(class_identifier
  (identifier) @namespace)

(class_identifier
  (identifier) @type
  .)

[
  (class_definition
    .
    (_)
    .
    (identifier) @type)
  (class_inherits
    (identifier) @type)
  (include_statement
    (identifier) @type)
  (require_statement
    (identifier) @type)
]

[
  (resource_declaration
    type: (identifier) @type)
  (resource_default
    type: (identifier) @type)
  (resource_reference
    .
    (identifier) @type)
  (resource_collector
    .
    (identifier) @type)
]

(node_name
  (identifier) @type)

; Functions
[
  (defined_resource_type
    "define"
    .
    (identifier) @function)
  (function_declaration
    "function"
    .
    (identifier) @function)
]

[
  (defined_resource_type
    "define"
    .
    (class_identifier
      (identifier) @function
      .))
  (function_declaration
    "function"
    .
    (class_identifier
      (identifier) @function
      .))
]

(function_call
  .
  (identifier) @function)

(function_call
  .
  (class_identifier
    (identifier) @function
    .))

(function_call
  (field_expression
    "."
    (identifier) @function.method))

(iterator_statement
  iterator: (field_expression
    "."
    (identifier) @function.method))

(iterator_statement
  iterator: (function_call
    .
    (identifier) @function))

[
  (parameter
    (variable
      (identifier) @variable.parameter))
  (parameter
    (variable
      "$" @variable.parameter))
]

[
  (lambda
    (variable
      (identifier) @variable.parameter))
  (lambda
    (variable
      "$" @variable.parameter))
]

(attribute
  name: (identifier) @variable.other.member)

(variable
  (class_identifier
    (identifier) @variable
    .))

; Keywords
[
  "class"
  "define"
  "node"
  "type"
] @keyword.storage.type

"function" @keyword.function

"inherits" @keyword

[
  "include"
  "require"
  "tag"
] @keyword.control.import

[
  "case"
  "else"
  "elsif"
  "if"
  "unless"
] @keyword.control.conditional

(default_case
  "default" @keyword.control.conditional)

[
  "and"
  "in"
  "or"
] @keyword.operator

; Literals
(string) @string

(attribute_type_entry
  name: (string) @variable.other.member)

(escape_sequence) @constant.character.escape

(regex) @string.regexp

(number) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  (default)
  (undef)
] @constant.builtin

; Signs
[
  "!"
  "!="
  "!~"
  "%"
  "*"
  "+"
  "+="
  "-"
  "->"
  "/"
  "<"
  "<<"
  "<="
  "="
  "=="
  "=>"
  "=~"
  ">"
  ">="
  ">>"
  "?"
  "~>"
] @operator

[
  "@"
  "@@"
] @punctuation.special

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "<<|"
  "<|"
  "["
  "]"
  "{"
  "|"
  "|>"
  "|>>"
  "}"
] @punctuation.bracket

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)

(interpolation
  (identifier) @variable)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
