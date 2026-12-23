; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (identifier)
  (loop_enumerator)
  (loop_variable)
] @variable

[
  (compatible_identifier)
  (property_identifier)
] @variable.other.member

[
  (object_property
    .
    (identifier) @variable.other.member)
  (object_property
    .
    (string) @variable.other.member)
]

; Types
(primitive_type) @type.builtin

[
  "array"
  "bool"
  "int"
  "object"
  "secureObject"
  "secureString"
  "string"
] @type.builtin

[
  (type_declaration
    .
    (identifier) @type)
  (type
    (identifier) @type)
  (type_declaration
    "="
    (identifier) @type)
]

((identifier) @namespace
  (#any-of? @namespace "az" "sys"))

; What a file declares
(parameter_declaration
  .
  (identifier) @variable.parameter)

(parameter
  .
  (identifier) @variable.parameter)

[
  (module_declaration
    .
    (identifier) @namespace)
  (import_functionality
    "as"
    .
    (identifier) @namespace)
]

(user_defined_function
  name: (identifier) @function)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (member_expression
    property: (property_identifier) @function.method))

; @description('…'), @sys.secure()
(decorator
  "@" @attribute)

[
  (decorator
    (call_expression
      function: (identifier) @attribute))
  (decorator
    (call_expression
      function: (member_expression
        property: (property_identifier) @attribute)))
]

; Literals
[
  (string)
  (string_content)
] @string

(object_property
  .
  (string
    (string_content) @variable.other.member))

(object_property
  .
  (string) @variable.other.member)

(resource_declaration
  .
  (identifier)
  .
  (string
    (string_content) @type))

(resource_declaration
  .
  (identifier)
  .
  (string) @type)

[
  (import_functionality
    (string) @string.special.path)
  (import_functionality
    (string
      (string_content) @string.special.path))
  (module_declaration
    .
    (identifier)
    .
    (string) @string.special.path)
  (module_declaration
    .
    (identifier)
    .
    (string
      (string_content) @string.special.path))
  (using_statement
    (string) @string.special.path)
  (using_statement
    (string
      (string_content) @string.special.path))
]

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "metadata"
  "module"
  "output"
  "param"
  "provider"
  "resource"
  "test"
  "type"
  "var"
] @keyword.storage.type

"existing" @keyword.storage.modifier

"func" @keyword.function

[
  "assert"
  "targetScope"
] @keyword

[
  "as"
  "from"
  "import"
  "using"
  "with"
] @keyword.control.import

[
  "for"
  "in"
] @keyword.control.repeat

"if" @keyword.control.conditional

; Signs
[
  "!"
  "!="
  "!~"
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
  "=~"
  ">"
  ">="
  "?"
  "??"
  "|"
  "||"
] @operator

(nullable_type
  "?" @punctuation.special)

(nullable_return_type) @punctuation.special

[
  ","
  "."
  ".?"
  ":"
  "::"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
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

(diagnostic_comment) @keyword.directive
