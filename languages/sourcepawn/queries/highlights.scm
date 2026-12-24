; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "INVALID_FUNCTION" "INVALID_HANDLE" "INVALID_ENT_REFERENCE" "MaxClients" "_"))

(this) @variable.builtin

(macro_parameter) @variable.parameter

; Types
(type
  (identifier) @type)

(tag
  (identifier) @type)

((tag
  (identifier) @type.builtin)
  (#any-of? @type.builtin "Float" "String" "_"))

(primitive_type) @type.builtin

(new_expression
  type: (identifier) @type)

[
  (class
    name: (_) @type)
  (enum
    name: (_) @type)
  (enum_struct
    name: (_) @type)
  (funcenum
    name: (_) @type)
  (functag
    name: (_) @type)
  (methodmap
    name: (_) @type)
  (struct
    name: (_) @type)
  (typedef
    name: (_) @type)
  (typeset
    name: (_) @type)
]

(methodmap
  inherits: (_) @type)

; What is declared
[
  (function_declaration
    name: (_) @function)
  (function_definition
    name: (_) @function)
  (function_expression
    name: (_) @function)
  (local_function
    name: (_) @function)
]

(operator_name
  "operator" @keyword.function
  _ @operator)

(function_declaration
  alias: (_) @function)

(function_definition
  alias: (_) @function)

[
  (members
    (function_declaration
      name: (_) @function.method))
  (members
    (function_definition
      name: (_) @function.method))
  (property
    (function_declaration
      name: (_) @function.method))
  (property
    (function_definition
      name: (_) @function.method))
]

; The ones with no type are the constructor and the destructor
[
  (members
    (function_declaration
      !type
      !tag
      name: (_) @constructor))
  (members
    (function_definition
      !type
      !tag
      name: (_) @constructor))
]

(property
  name: (_) @variable.other.member)

(field
  name: (_) @variable.other.member)

(parameter
  name: (_) @variable.parameter)

(enum_entry
  name: (_) @type.enum.variant)

; Calls and fields
(field_expression
  field: (_) @variable.other.member)

(scoped_name
  scope: (_) @type
  name: (_) @variable.other.member)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (field_expression
    field: (_) @function.method))

(call_expression
  function: (scoped_name
    name: (_) @function.method))

(named_argument
  name: (_) @variable.parameter)

; `{a = 1}`, the value of a struct
(array
  (assignment_expression
    left: (identifier) @variable.other.member))

; Directives
[
  "#define"
  "#else"
  "#elseif"
  "#endif"
  "#if"
  (preproc_name)
] @keyword.directive

[
  "#include"
  "#tryinclude"
] @keyword.control.import

(preproc_text) @string

(preproc_define
  name: (_) @constant)

(preproc_define
  name: (_) @function.macro
  parameters: (_))

; Keywords
[
  "class"
  "enum"
  "funcenum"
  "functag"
  "methodmap"
  "struct"
  "typedef"
  "typeset"
] @keyword.storage.type

[
  "decl"
  "let"
  "property"
] @keyword.storage.type

(variable_declaration
  "new" @keyword.storage.type)

[
  "__nullable__"
  "native"
  (modifier)
] @keyword.storage.modifier

(funcenum_member
  "public" @keyword.storage.modifier)

(functag
  "public" @keyword.storage.modifier)

[
  "builtin"
  "forward"
  "function"
] @keyword.function

(function_declaration
  "native" @keyword.function)

"using" @keyword.control.import

(new_expression
  "new" @keyword.operator)

[
  "defined"
  "delete"
  "sizeof"
  "view_as"
] @keyword.operator

(static_assert
  [
    "assert"
    "static_assert"
  ] @function.builtin)

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

"return" @keyword.control.return

; Literals
(string) @string

(preproc_include
  path: (_) @string.special.path)

(character) @constant.character

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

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
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

(rest) @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(conditional_expression
  [
    "?"
    ":"
  ] @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(view_as
  [
    "<"
    ">"
  ] @punctuation.bracket)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
