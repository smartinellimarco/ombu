; From nvim-treesitter (Apache-2.0).

(identifier) @variable

(module) @namespace

; Types

(concrete_type) @type

((concrete_type) @type.builtin
  (#any-of? @type.builtin
    "Bool" "Box" "Dec" "Dict" "F32" "F64" "I128" "I16" "I32" "I64" "I8" "List" "Set" "Str" "Try" "U128"
    "U16" "U32" "U64" "U8"))

(bound_variable) @type.parameter

(inferred) @type.builtin

(tag_type) @type.enum.variant

(tag
  (identifier) @type.enum.variant)

((tag
  (identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "False" "True"))

(ident
  (module) @type)

(requires_for_clause
  (module) @type)

(exposing
  (ident
    (identifier) @variable))

; Members and parameters

(field_name) @variable.other.member

(record_field_expr
  .
  (field_name) @variable
  .)

[
  (record_field_pattern
    .
    (field_name) @variable
    .)
  (record_field_pattern
    (field_name) @variable
    .
    (default_value))
]

(field_access_expr
  (identifier) @variable.other.member)

(accessor_function
  (identifier) @variable.other.member)

(tuple_access_expr
  index: (int) @variable.other.member)

(package_ref
  (identifier) @namespace)

(platform_ref
  (identifier) @namespace)

(import_ident
  (identifier) @namespace)

(import_path
  "/" @punctuation.delimiter)

(import_path
  root: _ @punctuation.delimiter)

((identifier_pattern
  (identifier) @variable.parameter)
  (#has-ancestor? @variable.parameter "argument_patterns"))

((as_pattern
  (identifier) @variable.parameter)
  (#has-ancestor? @variable.parameter "argument_patterns"))

((spread_pattern
  (identifier) @variable.parameter)
  (#has-ancestor? @variable.parameter "argument_patterns"))

([
  (record_field_pattern
    .
    (field_name) @variable.parameter
    .)
  (record_field_pattern
    (field_name) @variable.parameter
    .
    (default_value))
]
  (#has-ancestor? @variable.parameter "argument_patterns"))

[
  (unset_record_field)
  (wildcard_pattern)
] @variable.builtin

; Functions

(annotation_type_def
  (annotation_pre_colon
    (identifier) @function)
  [
    (function_type)
    (where_implements
      type: (function_type))
  ])

(inferred_associated_annotation
  (annotation_pre_colon
    (identifier) @function))

(typed_ident
  (identifier) @function
  (function_type))

(requires_for_clause
  (identifier) @function
  (function_type))

(value_declaration
  (decl_left
    (identifier_pattern
      (identifier) @function))
  body: (expr_body
    (anon_fun_expr)))

(static_dispatch_target
  (identifier) @function.method)

(function_call_pnc_expr
  caller: (variable_expr
    (identifier) @function))

(function_call_pnc_expr
  caller: (field_access_expr
    (identifier) @function.method))

(bin_op_expr
  (operator
    [
      "->"
      "|>"
    ])
  .
  (variable_expr
    (identifier) @function))

(apply_expr
  caller: (variable_expr
    (identifier) @function))

(apply_expr
  caller: (field_access_expr
    (identifier) @function.method))

(record_expr
  (variable_expr
    (identifier) @function)
  .
  "<-")

; Literals

[
  (const_pattern
    "\"")
  (multiline_string)
  (string)
] @string

[
  (package_ref
    (string) @string.special.url)
  (platform_ref
    (package_uri) @string.special.url)
]

(import_file_expr
  (string) @string.special.path)

(name) @string

(char) @constant.character

(escape_char) @constant.character.escape

(interpolation_char) @none

(string_pattern_capture) @none

(interpolation_char
  [
    "$("
    "${"
    "\\("
    ")"
    "}"
  ] @punctuation.special)

(string_pattern_capture
  [
    "${"
    "}"
  ] @punctuation.special)

[
  (int)
  (number_with_suffix)
  (xint)
] @constant.numeric.integer

(float) @constant.numeric.float

((number_with_suffix) @constant.numeric.float
  (#match? @constant.numeric.float "^-?[0-9_]+([.][0-9]|[eE])|[.](Dec|F32|F64)$"))

(literal_type_suffix) @type

(record_builder_suffix) @type

[
  "false"
  "true"
] @constant.builtin.boolean

"null" @constant.builtin

; Comments

(line_comment) @comment.line

(doc_comment) @comment.line.documentation

; Keywords

[
  "app"
  "dbg"
  "expect"
  "exposes"
  "hosted"
  "implements"
  "imports"
  "interface"
  "module"
  "package"
  "packages"
  "platform"
  "provides"
  "requires"
  "targets"
  (to)
  (where)
] @keyword

"var" @keyword.storage.type

"as" @keyword.operator

[
  "exposing"
  "import"
  (as)
] @keyword.control.import

[
  "else"
  "else if"
  "if"
  "is"
  "then"
  "when"
  (match)
] @keyword.control.conditional

[
  "for"
  "for!"
  "in"
  "while"
  (break_expr)
] @keyword.control.repeat

(requires_for_clause
  "for" @keyword)

"return" @keyword.control.return

[
  "crash"
  (todo_expr)
] @keyword.control.exception

; Signs

[
  "!"
  "&"
  "*"
  "-"
  "->"
  ".."
  "::"
  "<-"
  "="
  "^"
  "|"
  (arrow)
  (colon_equals)
  (default_value)
  (double_colon)
  (fat_arrow)
  (operator)
  (operator_identifier)
  (optional_access)
  (optional_field)
  (suffix_operator)
] @operator

[
  (operator
    [
      "and"
      "or"
    ])
  (operator_identifier
    [
      "and"
      "or"
    ])
] @keyword.operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  ".("
  ".{"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(anon_fun_expr
  [
    "|"
    "||"
  ] @punctuation.bracket)

(anon_fun_expr
  "\\" @keyword.function)
