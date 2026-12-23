; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "ans" "nargin" "nargout" "varargin" "varargout"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Inf" "NaN" "eps" "inf" "intmax" "intmin" "nan" "pi" "realmax" "realmin")
  (#is-not? local))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

(ignored_argument) @variable.builtin

(end_keyword) @variable.builtin

; Functions: what a call names may be an array of this function, and a name of it stays as it is
((function_call
  name: (identifier) @function)
  (#is-not? local))

(field_expression
  field: (identifier) @variable.other.member)

(field_expression
  field: (function_call
    name: (identifier) @function.method))

(assignment
  left: (field_expression
    field: (function_call
      name: (identifier) @variable.other.member)))

(assignment
  left: (function_call
    name: (identifier) @variable))

(function_definition
  name: (identifier) @function)

(function_signature
  name: (identifier) @function)

(function_definition
  name: (property_name
    (identifier) @function))

(handle_operator
  (identifier) @function)

(validation_functions
  (identifier) @function)

(validation_functions
  (function_call
    name: (identifier) @function))

(function_arguments
  (identifier) @variable.parameter)

(lambda
  (arguments
    (identifier) @variable.parameter))

; Classes
(class_definition
  name: (identifier) @type)

(superclass
  (identifier) @type)

(superclasses
  (property_name
    (identifier) @type))

(superclasses
  (property_name
    (identifier) @namespace
    .
    "."))

(metaclass_operator
  (identifier) @type)

(attribute
  .
  (identifier) @attribute)

(attribute
  (identifier)
  (identifier) @constant)

(property
  name: (identifier) @variable.other.member)

(property
  name: (property_name
    (identifier) @variable.other.member))

(property
  name: (_)
  (identifier) @type)

(arguments_statement
  (property
    name: (identifier) @variable.parameter))

(property
  (identifier) @type.builtin
  (#any-of? @type.builtin "cell"
    "char" "double" "function_handle" "int16" "int32" "int64" "int8" "logical" "single" "string" "struct"
    "table" "uint16" "uint32" "uint64" "uint8"))

(events
  (identifier) @constant)

(enum
  .
  (identifier) @type.enum.variant)

; Commands, as `hold on`
(command_name) @function

(command_argument) @string

((command
  (command_name) @keyword.control.import
  (command_argument) @namespace)
  (#eq? @keyword.control.import "import"))

; Literals
(number) @constant.numeric

(string) @string

[
  (escape_sequence)
  (formatting_sequence)
] @constant.character.escape

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^%[{]"))

(line_continuation) @punctuation.special

; Keywords: an end is of what it ends
(class_definition
  [
    "classdef"
    "end"
  ] @keyword.storage.type)

(arguments_statement
  [
    "arguments"
    "end"
  ] @keyword.storage.type)

(enumeration
  [
    "end"
    "enumeration"
  ] @keyword.storage.type)

(events
  [
    "end"
    "events"
  ] @keyword.storage.type)

(methods
  [
    "end"
    "methods"
  ] @keyword.storage.type)

(properties
  [
    "end"
    "properties"
  ] @keyword.storage.type)

[
  "get."
  "global"
  "persistent"
  "set."
] @keyword.storage.modifier

(function_definition
  [
    "end"
    "endfunction"
    "function"
  ] @keyword.function)

[
  "case"
  "else"
  "elseif"
  "if"
  "otherwise"
  "switch"
] @keyword.control.conditional

(if_statement
  "end" @keyword.control.conditional)

(switch_statement
  "end" @keyword.control.conditional)

[
  "for"
  "parfor"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(for_statement
  "end" @keyword.control.repeat)

(while_statement
  "end" @keyword.control.repeat)

[
  "catch"
  "try"
] @keyword.control.exception

(try_statement
  "end" @keyword.control.exception)

"spmd" @keyword.control

(spmd_statement
  "end" @keyword.control)

(return_statement) @keyword.control.return

; Signs
[
  "&"
  "&&"
  "'"
  "*"
  "+"
  "-"
  ".'"
  ".*"
  ".+"
  ".-"
  "./"
  ".\\"
  ".^"
  "/"
  ":"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "?"
  "@"
  "\\"
  "^"
  "|"
  "||"
  "~"
  "~="
] @operator

(ignored_argument) @variable.builtin

[
  ","
  "."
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
