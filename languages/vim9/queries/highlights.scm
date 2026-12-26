; inherits: _vim

(parameter
  name: (identifier) @variable.parameter)

(spread_parameter
  name: (identifier) @variable.parameter)

(function_definition
  name: (identifier) @function)

(function_definition
  name: (scoped_identifier
    (identifier) @function))

(function_signature
  name: (identifier) @function.method)

(class_definition
  body: (function_definition
    name: (identifier) @function.method))

(class_definition
  body: (member_statement
    (function_definition
      name: (identifier) @function.method)))

(enum_definition
  body: (function_definition
    name: (identifier) @function.method))

(class_definition
  name: (identifier) @type)

(interface_definition
  name: (identifier) @type)

(enum_definition
  name: (identifier) @type.enum)

(type_definition
  name: (identifier) @type)

(import_statement
  name: (identifier) @namespace)

(scoped_type
  scope: (identifier) @namespace)

(enum_value
  name: (identifier) @type.enum.variant)

(_
  [
    "class"
    "enum"
    "interface"
  ]
  body: (variable_declaration
    left: [
      (identifier) @variable.other.member
      (typed_variable
        name: (identifier) @variable.other.member)
    ]))

(class_definition
  body: (member_statement
    (variable_declaration
      left: (identifier) @variable.other.member)))

(class_definition
  body: (member_statement
    (variable_declaration
      left: (typed_variable
        name: (identifier) @variable.other.member))))

(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "any" "blob" "bool" "channel" "dict" "float" "func" "job" "list" "none" "number" "object" "string"
    "tuple" "void"))

(function_type
  "func" @type.builtin)

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "true" "false"))

((identifier) @constant.builtin
  (#match? @constant.builtin
    "^null(_(blob|channel|class|dict|function|job|list|object|partial|string|tuple))?$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "this" "super"))

[
  "def"
  "enddef"
] @keyword.function

[
  "class"
  "endclass"
  "enum"
  "endenum"
  "interface"
  "endinterface"
] @keyword.storage.type

[
  "extends"
  "implements"
] @keyword

(variable_declaration
  (command_name) @keyword.storage.type)

(type_definition
  (command_name) @keyword.storage.type)

(member_statement
  (command_name) @keyword.storage.modifier)

(import_statement
  [
    (command_name)
    "autoload"
    "as"
  ] @keyword.control.import)

(export_statement
  (command_name) @keyword.control.import)

((command
  name: (command_name) @keyword.directive)
  (#any-of? @keyword.directive "vim9s" "vim9sc" "vim9scr" "vim9scri" "vim9scrip" "vim9script"))

[
  "++"
  "--"
  "=>"
] @operator

"..." @punctuation.special

[
  (generic_type
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (cast_expression
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (type_arguments
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (type_parameters
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

(typed_variable
  ":" @punctuation.delimiter)

(parameter
  ":" @punctuation.delimiter)

(spread_parameter
  ":" @punctuation.delimiter)

(function_definition
  ":" @punctuation.delimiter)

(function_signature
  ":" @punctuation.delimiter)

(function_type
  ":" @punctuation.delimiter)

(lambda_expression
  ":" @punctuation.delimiter)

(command_value) @string.special
