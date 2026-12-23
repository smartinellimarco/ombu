; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
(builtin_type) @type.builtin

(type_declaration
  .
  (identifier) @type)

[
  (pointer_type
    (identifier) @type)
  (slice_type
    (identifier) @type)
  (array_type
    (identifier) @type)
  (tagged_union_type
    (identifier) @type)
  (error_type
    (identifier) @type)
  (const_type
    (identifier) @type)
  (unwrapped_type
    (identifier) @type)
  (tuple_type
    (identifier) @type)
]

[
  (function_declaration
    returns: (identifier) @type)
  (parameter
    ":"
    (identifier) @type)
  (field
    ":"
    (identifier) @type)
  (global_binding
    ":"
    (identifier) @type)
  (let_declaration
    ":"
    .
    (identifier) @type)
  (let_expression
    ":"
    .
    (identifier) @type)
  (const_declaration
    ":"
    .
    (identifier) @type)
  (cast_expression
    as_cast: (identifier) @type
    .)
  (size_expression
    (identifier) @type)
]

(scoped_type_identifier
  path: (identifier) @namespace)

(scoped_type_identifier
  name: (identifier) @type)

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(struct_literal
  .
  (identifier) @type)

((scoped_type_identifier
  path: (identifier) @type
  name: (identifier) @type.enum.variant)
  (#match? @type.enum.variant "^[A-Z][A-Z0-9_]*$"))

(enum_field
  .
  (identifier) @type.enum.variant)

; Modules
(use_statement
  (identifier) @namespace)

(use_statement
  (scoped_type_identifier
    (identifier) @namespace))

(use_statement
  "{"
  (identifier) @variable)

; Members and parameters
(field
  .
  (identifier) @variable.other.member)

(field_assignment
  .
  (identifier) @variable.other.member)

(member_expression
  "."
  (_) @variable.other.member)

(parameter
  .
  (identifier) @variable.parameter)

(label
  (identifier) @label)

; Functions
(function_declaration
  name: (identifier) @function)

(call_expression
  callee: (identifier) @function)

(call_expression
  callee: (scoped_type_identifier
    name: (identifier) @function))

(call_expression
  callee: (scoped_type_identifier
    path: (identifier) @namespace))

(call_expression
  callee: (member_expression
    "."
    (identifier) @function.method))

((call_expression
  callee: (identifier) @function.builtin)
  (#any-of? @function.builtin "abort"
    "align" "alloc" "append" "assert" "delete" "free" "insert" "len" "offset" "size" "vaarg" "vaend"
    "vastart"))

(size_expression
  "size" @function.builtin)

[
  (declaration_attribute)
  (function_attribute)
] @attribute

[
  "@fini"
  "@init"
  "@noreturn"
  "@offset"
  "@packed"
  "@symbol"
  "@test"
  "@threadlocal"
] @attribute

; Literals
[
  (raw_string)
  (string)
] @string

(rune) @constant.character

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(float) @constant.numeric.float

(integer_suffix) @type.builtin

(boolean) @constant.builtin.boolean

[
  (null)
  (void)
] @constant.builtin

"_" @variable.builtin

; Keywords
[
  "const"
  "def"
  "enum"
  "let"
  "struct"
  "type"
  "union"
] @keyword.storage.type

[
  "nullable"
  "static"
] @keyword.storage.modifier

(const_type
  "const" @keyword.storage.modifier)

"fn" @keyword.function

"defer" @keyword

[
  "case"
  "else"
  "if"
  "match"
  "switch"
] @keyword.control.conditional

[
  "break"
  "for"
] @keyword.control.repeat

((identifier) @keyword.control.repeat
  (#eq? @keyword.control.repeat "continue"))

[
  "return"
  "yield"
] @keyword.control.return

[
  "export"
  "use"
] @keyword.control.import

[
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
  "&&="
  "&="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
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
  "?"
  "^"
  "^="
  "^^"
  "^^="
  "|"
  "|="
  "||"
  "||="
  "~"
  ".."
  "..."
] @operator

[
  ","
  "."
  ":"
  "::"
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

(comment) @comment.line
