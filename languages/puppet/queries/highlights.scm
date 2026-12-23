; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Names. One with no `$` is a word: a string with no quotes
(identifier) @string

(variable
  "$" @variable)

(variable
  (identifier) @variable)

; ${name['key']}
(interpolation
  .
  "${"
  .
  [
    (identifier) @variable
    (access_expression
      .
      (identifier) @variable)
    (access_expression
      .
      (access_expression
        .
        (identifier) @variable))
    (field_expression
      .
      (identifier) @variable)
  ])

(attribute
  name: (identifier) @variable.other.member)

; User <| title == 'luke' |>
((binary_expression
  left: (identifier) @variable.other.member)
  (#has-ancestor? @variable.other.member resource_collector))

(field_expression
  field: (identifier) @variable.other.member)

; Types
((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @type.builtin
  (#any-of? @type.builtin
    "Array" "Boolean" "Data" "Default" "Float" "Hash" "Integer" "Regexp" "String" "Undef" "Variant"))

(class_identifier
  (identifier) @namespace)

(class_identifier
  (identifier) @type
  .)

[
  (class_definition
    name: (identifier) @type)
  (class_inherits
    (identifier) @type)
  (include_statement
    (identifier) @type)
  (type_declaration
    name: (identifier) @type)
]

[
  (resource_collector
    type: (identifier) @type)
  (resource_declaration
    type: (identifier) @type)
  (resource_default
    type: (identifier) @type)
]

(node_name
  (identifier) @type)

(variable
  (class_identifier
    (identifier) @namespace))

(variable
  (class_identifier
    (identifier) @variable
    .))

(interpolation
  .
  "${"
  .
  (class_identifier
    (identifier) @variable
    .))

; Functions
[
  (defined_resource_type
    name: (identifier) @function)
  (defined_resource_type
    name: (class_identifier
      (identifier) @function
      .))
  (function_declaration
    name: (identifier) @function)
  (function_declaration
    name: (class_identifier
      (identifier) @function
      .))
]

(function_call
  function: (identifier) @function)

(function_call
  function: (class_identifier
    (identifier) @function
    .))

(function_call
  function: (field_expression
    field: (identifier) @function.method))

((function_call
  function: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((function_call
  function: (identifier) @keyword.control.return)
  (#eq? @keyword.control.return "return"))

(parameter
  name: (variable
    "$" @variable.parameter
    (identifier) @variable.parameter))

; Keywords
[
  "class"
  "define"
  "node"
  "type"
] @keyword.storage.type

[
  "function"
  "plan"
] @keyword.function

"inherits" @keyword

[
  "contain"
  "include"
  "realize"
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

[
  "and"
  "in"
  "or"
] @keyword.operator

; Literals
[
  (heredoc_content)
  (string)
] @string

; Struct[{ 'name' => String }]
(access_expression
  (hash
    (attribute
      name: (string) @variable.other.member)))

[
  (heredoc_end)
  (heredoc_start)
] @label

(escape_sequence) @constant.character.escape

(regex) @string.regexp

(number) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  (default)
  (undef)
] @constant.builtin

(case_item
  (default) @keyword.control.conditional)

(selector
  (attribute
    name: (default) @keyword.control.conditional))

; Signs
[
  "!"
  "!="
  "!~"
  "%"
  "*"
  "+"
  "+="
  "+>"
  "-"
  "-="
  "->"
  "/"
  "<"
  "<-"
  "<<"
  "<="
  "<~"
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

(attribute
  name: "*" @operator)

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

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
