(identifier) @variable

((identifier) @type
  (#match? @type "^_*[A-Z]"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Types
(type
  name: (identifier) @type)

((type
  name: (identifier) @type.builtin)
  (#any-of? @type.builtin "Any" "Array" "Bool" "Class" "Dynamic" "Enum" "Float" "Int" "Map" "Null" "Single" "String" "UInt" "Void"))

[
  (abstract_declaration
    name: (identifier) @type)
  (class_declaration
    name: (identifier) @type)
  (enum_declaration
    name: (identifier) @type)
  (interface_declaration
    name: (identifier) @type)
  (type_constraint
    name: (identifier) @type.parameter)
  (typedef_declaration
    name: (identifier) @type)
]

; The names a declaration has are written as types
(abstract_declaration
  name: (_)
  .
  (type_params
    (type
      name: (identifier) @type.parameter)))

(class_declaration
  name: (_)
  .
  (type_params
    (type
      name: (identifier) @type.parameter)))

(function_declaration
  (type_params
    (type
      name: (identifier) @type.parameter)))

(typedef_declaration
  name: (_)
  .
  (type_params
    (type
      name: (identifier) @type.parameter)))

(package_name) @namespace

(path
  (identifier) @namespace)

((path
  (identifier) @type)
  (#match? @type "^_*[A-Z]"))

(import_statement
  alias: (identifier) @type)

; Members
(member_expression
  member: (identifier) @variable.other.member)

((member_expression
  member: (identifier) @type)
  (#match? @type "^[A-Z][a-zA-Z\\d]*[a-z]"))

((member_expression
  member: (identifier) @constant)
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; `haxe.macro.Expr`
((member_expression
  object: (identifier) @namespace
  member: (identifier) @_type)
  (#eq? @namespace "haxe"))

(class_body
  (variable_declaration
    (variable
      name: (identifier) @variable.other.member)))

(structure_type
  (variable_declaration
    (variable
      name: (identifier) @variable.other.member)))

(structure_field
  name: (identifier) @variable.other.member)

(object_field
  name: (identifier) @variable.other.member)

(object_field
  name: (string) @variable.other.member)

(abstract_declaration
  "enum"
  body: (class_body
    (variable_declaration
      (variable
        name: (identifier) @type.enum.variant))))

(enum_constructor
  name: (identifier) @type.enum.variant)

; Parameters
(parameter
  name: (identifier) @variable.parameter)

(type_argument
  name: (identifier) @variable.parameter)

(arrow_function
  parameter: (identifier) @variable.parameter)

(catch_clause
  name: (identifier) @variable.parameter)

; Functions
(function_declaration
  name: (identifier) @function)

(class_body
  (function_declaration
    name: (identifier) @function.method))

(structure_type
  (function_declaration
    name: (identifier) @function.method))

(function_expression
  name: (identifier) @function)

(function_declaration
  name: "new" @constructor)

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((call_expression
  function: (identifier) @function.builtin)
  (#eq? @function.builtin "trace"))

(call_expression
  function: (member_expression
    member: (identifier) @function.method))

((call_expression
  function: (member_expression
    member: (identifier) @constructor))
  (#match? @constructor "^[A-Z]"))

(new_expression
  type: (type
    name: (identifier) @constructor))

(metadata
  name: (identifier) @attribute)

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
  "final"
  "interface"
  "typedef"
  "var"
] @keyword.storage.type

(modifier) @keyword.storage.modifier

(local_declaration
  "static" @keyword.storage.modifier)

(function_expression
  "inline" @keyword.storage.modifier)

[
  "extends"
  "from"
  "implements"
  "macro"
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
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "do"
  "for"
  "while"
  (break)
  (continue)
] @keyword.control.repeat

(for_expression
  "in" @keyword.control.repeat)

"return" @keyword.control.return

[
  "catch"
  "throw"
  "try"
] @keyword.control.exception

[
  "cast"
  "is"
  "new"
  "untyped"
] @keyword.operator

(binary_expression
  "in" @keyword.operator)

(function_declaration
  name: "new" @constructor)

[
  (super)
  (this)
] @variable.builtin

(access
  [
    "default"
    "dynamic"
    "get"
    "never"
    "null"
    "set"
  ] @keyword.storage.modifier)

[
  "#else"
  "#elseif"
  "#if"
  (preprocessor_end)
  (preprocessor_message)
] @keyword.directive

(preprocessor_condition) @constant

[
  ","
  "."
  ":"
  ";"
  "?."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(bool) @constant.builtin.boolean

(null) @constant.builtin

(regex) @string.regexp

(regex_flags) @constant.character

(interpolation) @string.special

(interpolation
  (identifier) @variable)

(interpolation
  [
    "$"
    "${"
    "}"
  ] @punctuation.special)

(reification
  [
    "${"
    "}"
  ] @punctuation.special)

[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&&="
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  "..."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
  "~"
] @operator

(type_params
  [
    "<"
    ">"
  ] @punctuation.bracket)

(ternary_expression
  ":" @operator)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
