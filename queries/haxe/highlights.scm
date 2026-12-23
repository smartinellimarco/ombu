; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Types
(type_name) @type

(type
  type_name: (identifier) @type)

(type
  built_in: (identifier) @type.builtin)

(function_arg
  (type
    (identifier) @type))

(function_arg
  (type
    built_in: (identifier) @type.builtin))

[
  (class_declaration
    name: (identifier) @type)
  (interface_declaration
    name: (identifier) @type)
  (typedef_declaration
    name: (identifier) @type)
  (enum_abstract_declaration
    name: (identifier) @type)
]

(enum_declaration
  name: (identifier) @type.enum)

(package_name) @namespace

; Functions
(member_expression
  member: (identifier) @variable.other.member)

(function_declaration
  name: (identifier) @function)

(class_declaration
  body: (block
    (function_declaration
      name: (identifier) @function.method)))

(interface_declaration
  body: (block
    (function_declaration
      name: (identifier) @function.method)))

(function_declaration
  name: "new" @constructor)

(function_arg
  name: (identifier) @variable.parameter)

(catch_clause
  name: (identifier) @variable.parameter)

(call_expression
  object: (identifier) @function)

((call_expression
  object: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(call_expression
  object: (member_expression
    member: (identifier) @function.method))

((call_expression
  object: (identifier) @function.builtin)
  (#eq? @function.builtin "trace"))

(call_expression
  constructor: (type_name) @type)

; Fields
[
  (enum_declaration
    body: (block
      (identifier) @type.enum.variant))
  (enum_declaration
    body: (block
      (call_expression
        object: (identifier) @type.enum.variant)))
]

[
  (class_declaration
    body: (block
      (variable_declaration
        name: (identifier) @variable.other.member)))
  (enum_abstract_declaration
    body: (block
      (variable_declaration
        name: (identifier) @type.enum.variant)))
]

(structure_type
  (pair
    .
    (identifier) @variable.other.member))

(object
  (pair
    .
    (identifier) @variable.other.member))

(metadata
  name: (_) @attribute)

(metadata
  [
    "@"
    "@:"
  ] @attribute)

; Keywords
[
  "abstract"
  "class"
  "enum"
  "interface"
  "typedef"
] @keyword.storage.type

[
  "final"
  "var"
] @keyword.storage.type

[
  "dynamic"
  "extern"
  "inline"
  "macro"
  "overload"
  "override"
  "private"
  "public"
  "static"
] @keyword.storage.modifier

[
  "extends"
  "implements"
  "from"
  "to"
] @keyword

"function" @keyword.function

[
  "import"
  "package"
  "using"
] @keyword.control.import

(import_statement
  [
    "as"
    "in"
  ] @keyword.control.import)

(import_statement
  "*" @operator)

[
  "else"
  "if"
  "switch"
  "case"
  "default"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

(for_statement
  "in" @keyword.control.repeat)

(comprehension_for
  "in" @keyword.control.repeat)

"return" @keyword.control.return

[
  "catch"
  "throw"
  "try"
] @keyword.control.exception

[
  "cast"
  "untyped"
  "$type"
] @keyword.operator

(call_expression
  "new" @keyword.operator)

[
  "this"
  (reserved_keyword)
] @variable.builtin

((identifier) @variable.builtin
  (#eq? @variable.builtin "super"))

(access_identifiers
  [
    "default"
    "dynamic"
    "get"
    "never"
    "null"
    "set"
  ] @keyword.storage.modifier)

(preprocessor_statement
  [
    "#"
    "if"
    "elseif"
    "else"
    "end"
  ] @keyword.directive)

(preprocessor_statement
  condition: (identifier) @constant)

; Literals
(string) @string

(escape_sequence) @constant.character.escape

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_params
  [
    "<"
    ">"
  ] @punctuation.bracket)

(interpolation
  [
    "$"
    "${"
    "}"
  ] @punctuation.special)

(interpolation
  (_) @variable)

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(bool) @constant.builtin.boolean

(null) @constant.builtin

; Signs
[
  (operator)
  "="
  "->"
  "..."
  "?"
  "=>"
] @operator

(ternary_expression
  ":" @operator)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
