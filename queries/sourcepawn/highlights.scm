; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Types
(type
  (identifier) @type)

(old_type
  (identifier) @type)

[
  (any_type)
  (builtin_type)
  (old_builtin_type)
] @type.builtin

(new_expression
  class: (identifier) @type)

(methodmap
  name: (identifier) @type)

(methodmap
  inherits: (identifier) @type)

(enum_struct
  name: (identifier) @type)

(struct
  name: (identifier) @type)

(struct_declaration
  type: (identifier) @type)

(enum
  name: (identifier) @type.enum)

(typedef
  name: (identifier) @type)

(typeset
  name: (identifier) @type)

(functag
  name: (identifier) @type)

(funcenum
  name: (identifier) @type)

; What is declared
(function_definition
  name: (identifier) @function)

(function_declaration
  name: (identifier) @function)

(enum_struct_method
  name: (identifier) @function.method)

(methodmap_method
  name: (identifier) @function.method)

(methodmap_native
  name: (identifier) @function.method)

[
  (methodmap_method_constructor
    name: (identifier) @constructor)
  (methodmap_method_destructor
    name: (identifier) @constructor)
  (methodmap_native_constructor
    name: (identifier) @constructor)
  (methodmap_native_destructor
    name: (identifier) @constructor)
]

(methodmap_property
  name: (identifier) @variable.other.member)

(methodmap_property_getter) @function.method

(methodmap_property_setter
  "set" @function.method)

(parameter_declaration
  name: (identifier) @variable.parameter)

(enum_struct_field
  name: (identifier) @variable.other.member)

(struct_field
  name: (identifier) @variable.other.member)

(struct_field_value
  field: (identifier) @variable.other.member)

(enum_entry
  name: (identifier) @type.enum.variant)

; Calls and fields
(field_access
  field: (identifier) @variable.other.member)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (field_access
    field: (identifier) @function.method))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "assert" "static_assert"))

(array_scope_access
  field: (identifier) @variable.other.member)

(scope_access
  scope: (identifier) @type
  field: (identifier) @variable.other.member)

(named_arg
  arg_name: (identifier) @variable.parameter)

; Preprocessor
[
  "#assert"
  "#define"
  "#elseif"
  "#error"
  "#if"
  "#pragma"
  "#undef"
  "#warning"
  (preproc_else)
  (preproc_endif)
  (preproc_endinput)
] @keyword.directive

[
  "#include"
  "#tryinclude"
] @keyword.control.import

(preproc_define
  name: (identifier) @constant)

(preproc_macro
  name: (identifier) @function.macro)

(preproc_undefine
  name: (identifier) @constant)

(macro_param) @variable.parameter

(preproc_arg) @string

[
  (preproc_error
    (preproc_arg) @string)
  (preproc_warning
    (preproc_arg) @string)
]

; Keywords
[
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
  "property"
] @keyword.storage.type

(old_variable_declaration_statement
  "new" @keyword.storage.type)

(old_global_variable_declaration
  "new" @keyword.storage.type)

(old_for_loop_variable_declaration_statement
  "new" @keyword.storage.type)

[
  "const"
  "native"
  "public"
  (variable_storage_class)
  (visibility)
] @keyword.storage.modifier

(typedef_expression
  "function" @keyword.function)

(function_declaration_kind) @keyword.function

[
  (alias_operator)
  "operator"
] @keyword.function

[
  (new_expression
    "new" @keyword.operator)
  (dynamic_array
    "new" @keyword.operator)
]

[
  "delete"
  "sizeof"
  "view_as"
] @keyword.operator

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
] @keyword.control.repeat

[
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

"return" @keyword.control.return

((return_statement) @keyword.control.return
  (#match? @keyword.control.return "^return\\s*;$"))

; Literals
(string_literal) @string

(packed_string_literal) @string

(system_lib_string) @string.special.path

(preproc_include
  path: (string_literal) @string.special.path)

(preproc_tryinclude
  path: (string_literal) @string.special.path)

(char_literal) @constant.character

(character) @constant.character

(escape_sequence) @constant.character.escape

(int_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

(bool_literal) @constant.builtin.boolean

(null) @constant.builtin

[
  (ignore_argument)
  (this)
] @variable.builtin

((identifier) @variable.builtin
  (#any-of? @variable.builtin "INVALID_FUNCTION" "INVALID_HANDLE" "INVALID_ENT_REFERENCE" "MaxClients"))

; Signs
[
  "!"
  "!="
  "%"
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

(rest_operator) @operator

[
  ","
  "."
  ":"
  ";"
  "::"
] @punctuation.delimiter

(ternary_expression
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

(dimension) @punctuation.bracket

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
