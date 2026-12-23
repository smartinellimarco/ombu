; From Helix (MPL-2.0).

(identifier) @variable

[
  (discard)
  (hole)
  (type_hole)
] @variable.builtin

; Modules and types
(module) @namespace

(import
  alias: (identifier) @namespace)

(remote_type_identifier
  module: (identifier) @namespace)

(remote_constructor_name
  module: (identifier) @namespace)

((field_access
  record: (identifier) @namespace
  field: (label) @function)
  (#is-not? local))

(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "BitArray" "Bool" "Float" "Int" "List" "Nil" "Result" "String" "UtfCodepoint"))

[
  (type_parameter)
  (type_var)
] @type.parameter

(constructor_name) @type.enum.variant

((constructor_name) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "True"))

((constructor_name) @constant.builtin
  (#eq? @constant.builtin "Nil"))

; Members and parameters
(label) @variable.other.member

(tuple_access
  index: (integer) @variable.other.member)

(function_parameter
  label: (label) @label)

(arguments
  (argument
    label: (label) @label))

(record
  arguments: (arguments
    (argument
      label: (label) @variable.other.member)))

(function_parameter
  name: (identifier) @variable.parameter)

(constant
  name: (identifier) @constant)

; Functions
(unqualified_import
  name: (identifier) @function)

(function
  name: (identifier) @function)

(external_function
  name: (identifier) @function)

(function_call
  function: (identifier) @function)

(function_call
  function: (field_access
    field: (label) @function))

(binary_expression
  operator: "|>"
  right: (identifier) @function)

(binary_expression
  operator: "|>"
  right: (field_access
    field: (label) @function))

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(comment) @comment.line

[
  (module_comment)
  (statement_comment)
] @comment.line.documentation

(attribute
  "@" @attribute
  name: (identifier) @attribute)

(attribute_value
  (identifier) @constant.builtin)

(target) @constant.builtin

(bit_array_segment_option) @type.builtin

; Keywords
[
  "as"
  "external"
  "use"
] @keyword

[
  "const"
  "let"
  "type"
] @keyword.storage.type

[
  (opacity_modifier)
  (visibility_modifier)
] @keyword.storage.modifier

"fn" @keyword.function

[
  "case"
  "if"
] @keyword.control.conditional

"import" @keyword.control.import

[
  "assert"
  "panic"
  "todo"
] @keyword.control.exception

"echo" @keyword.debug

; Signs
[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "*."
  "+"
  "+."
  "-"
  "-."
  "->"
  ".."
  "/"
  "/."
  "<"
  "<-"
  "<."
  "<="
  "<=."
  "<>"
  "="
  "=="
  ">"
  ">."
  ">="
  ">=."
  "|"
  "|>"
  "||"
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

(module
  "/" @punctuation.delimiter)

[
  "#"
  "("
  ")"
  "<<"
  ">>"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
