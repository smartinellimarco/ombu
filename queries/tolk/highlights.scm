; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]*$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "self"))

(underscore) @variable.builtin

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "address"
    "any_address" "array" "bool" "builder" "cell" "coins" "continuation" "int" "never" "null" "self"
    "slice" "string" "tuple" "unknown" "varint16" "varint32" "varuint16" "varuint32" "void"))

((type_identifier) @type.builtin
  (#match? @type.builtin "^(u?int|bits|bytes)[0-9]+$"))

[
  (enum_declaration
    name: (identifier) @type.enum)
  (struct_declaration
    name: (identifier) @type)
  (type_alias_declaration
    name: (identifier) @type)
]

(type_parameter
  name: (identifier) @type.parameter)

(enum_member_declaration
  name: (identifier) @type.enum.variant)

; Members and parameters
(dot_access
  field: (identifier) @variable.other.member)

[
  (instance_argument
    name: (identifier) @variable.other.member)
  (struct_field_declaration
    name: (identifier) @variable.other.member)
]

(parameter_declaration
  name: (identifier) @variable.parameter)

((parameter_declaration
  name: (identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

(constant_declaration
  name: (identifier) @constant)

((dot_access
  obj: (identifier) @type)
  (#match? @type "^[A-Z][A-Za-z0-9]*[a-z]"))

; Functions
[
  (function_declaration
    name: (identifier) @function)
  (get_method_declaration
    name: (identifier) @function)
  (method_declaration
    name: (identifier) @function.method)
]

(function_call
  callee: (identifier) @function)

(function_call
  callee: (dot_access
    field: (identifier) @function.method))

(annotation
  "@" @attribute)

(annotation_name) @attribute

; Literals
(string_literal) @string

(import_directive
  path: (string_literal) @string.special.path)

[
  (number_literal)
  (numeric_index)
] @constant.numeric.integer

(version_value) @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

(null_literal) @constant.builtin

; Keywords
[
  "const"
  "contract"
  "enum"
  "global"
  "struct"
  "type"
  "val"
  "var"
] @keyword.storage.type

[
  (builtin_specifier)
  (struct_field_modifiers)
  "get"
  "lazy"
  "mutate"
  "private"
  "readonly"
  "redef"
] @keyword.storage.modifier

"fun" @keyword.function

"import" @keyword.control.import

"tolk" @keyword.directive

"asm" @keyword

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

[
  "do"
  "repeat"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

"return" @keyword.control.return

[
  "assert"
  "catch"
  "throw"
  "try"
] @keyword.control.exception

[
  "!is"
  "as"
  "is"
] @keyword.operator

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "<=>"
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "??"
  "^"
  "^/"
  "^="
  "^>>"
  "|"
  "|="
  "||"
  "~"
  "~/"
  "~>>"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_operator
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
