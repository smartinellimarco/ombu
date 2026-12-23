(identifier) @variable

((identifier) @constructor
  (#match? @constructor "^[A-Z]"))

(type_identifier
  (identifier) @type)

((type_identifier
  (identifier) @type.builtin)
  (#any-of? @type.builtin
    "array" "bool" "float" "int" "layout" "list" "obj" "option" "ref" "string" "unit" "vec" "void"))

(type_parameters
  (type_identifier
    (identifier) @type.parameter))

; Definitions

[
  "datatype"
  "object"
  "type"
] @keyword.storage.type

[
  "do"
  "val"
] @keyword.storage

[
  "fn"
  "fun"
] @keyword.function

[
  "import"
  "open"
] @keyword.control.import

[
  "case"
  "else"
  "if"
  "of"
  "then"
] @keyword.control.conditional

"fail" @keyword.control.exception

[
  "and"
  "as"
  "end"
  "in"
  "let"
  "local"
] @keyword

[
  "andalso"
  "andthen"
  "op"
  "orelse"
  "otherwise"
  "with"
  "without"
] @keyword.operator

[
  (constructor
    "of" @keyword)
  (object_declaration
    "of" @keyword)
]

(function_clause
  name: (identifier) @function)

(fn_expression
  name: (identifier) @function)

(value_declaration
  pattern: (identifier) @function
  value: (fn_expression))

((function_clause
  parameter: [
    (identifier) @variable.parameter
    (tuple_pattern
      [
        (annotated_pattern
          .
          (identifier) @variable.parameter)
        (identifier) @variable.parameter
      ])
  ])
  (#not-match? @variable.parameter "^[A-Z]"))

((fn_expression
  (match
    pattern: (identifier) @variable.parameter))
  (#not-match? @variable.parameter "^[A-Z]"))

(constructor
  name: (identifier) @constructor)

(object_declaration
  name: (identifier) @type)

(field_type
  name: (identifier) @variable.other.member)

; Values

(application
  function: (identifier) @function)

((application
  function: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(application_pattern
  constructor: (identifier) @constructor)

(field
  name: (identifier) @variable.other.member)

(field_pattern
  name: (identifier) @variable.other.member)

(projection
  field: (identifier) @variable.other.member)

(with_expression
  name: (identifier) @variable.other.member)

(without_expression
  name: (identifier) @variable.other.member)

((identifier) @constructor
  (#any-of? @constructor "nil" "NONE" "SOME"))

(wildcard) @comment

; Literals

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[-+]?([0-9]*[.]|[0-9]+[eE])"))

((number) @constant.character
  (#match? @constant.character "^0'"))

(boolean) @constant.builtin.boolean

(unit) @constant.builtin

(string) @string

(escape_sequence) @constant.character.escape

(import_declaration
  path: (string) @string.special.path)

; What the text of a document is
((embedding
  (application
    function: (identifier) @_name
    argument: (layout
      (text) @markup.heading)))
  (#match? @_name "^((sub)*section|title)$"))

((embedding
  (application
    function: (identifier) @_name
    argument: (layout
      (text) @markup.bold)))
  (#any-of? @_name "b" "bf" "bold"))

((embedding
  (application
    function: (identifier) @_name
    argument: (layout
      (text) @markup.italic)))
  (#any-of? @_name "em" "it" "italic"))

; Signs

[
  (operator)
  "#"
  "->"
  "="
  "=>"
  "|"
] @operator

(tuple_type
  "*" @operator)

[
  ","
  "/"
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(embedding
  [
    "["
    "]"
  ] @punctuation.special)

[
  (comment)
  (layout_comment)
] @comment.block
