; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types
(type_reference_expression
  (identifier) @type)

((type_reference_expression
  (identifier) @type.builtin)
  (#any-of? @type.builtin "any"
    "bool" "byte" "char" "f32" "f64" "i128" "i16" "i32" "i64" "i8" "int" "isize" "map" "rune" "string"
    "thread" "u128" "u16" "u32" "u64" "u8" "usize" "voidptr"))

(qualified_type
  module: (reference_expression
    (identifier) @namespace))

(struct_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(type_declaration
  name: (identifier) @type)

(static_receiver
  (reference_expression
    (identifier) @type))

(generic_parameter
  (identifier) @type.parameter)

(enum_field_definition
  name: (identifier) @type.enum.variant)

(enum_fetch
  (reference_expression
    (identifier) @type.enum.variant))

(const_definition
  name: (identifier) @constant)

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; Members and parameters
(selector_expression
  field: (reference_expression
    (identifier) @variable.other.member))

(field_name
  (reference_expression
    (identifier) @variable.other.member))

(struct_field_declaration
  name: (identifier) @variable.other.member)

(global_var_definition
  name: (identifier) @variable.other.member)

(parameter_declaration
  name: (identifier) @variable.parameter)

(receiver
  name: (identifier) @variable.parameter)

; Functions
(function_declaration
  name: (identifier) @function)

(function_declaration
  receiver: (receiver)
  name: (identifier) @function.method)

(static_method_declaration
  name: (identifier) @function.method)

(interface_method_definition
  name: (identifier) @function.method)

(call_expression
  name: (reference_expression
    (identifier) @function))

(call_expression
  name: (selector_expression
    field: (reference_expression
      (identifier) @function.method)))

((call_expression
  name: (reference_expression
    (identifier) @function.builtin))
  (#any-of? @function.builtin "cap"
    "eprint" "eprintln" "exit" "free" "isreftype" "panic" "print" "print_backtrace" "println" "sizeof"
    "typeof"))

((call_expression
  name: (reference_expression
    (identifier) @keyword.control.exception))
  (#any-of? @keyword.control.exception "error" "error_with_code" "panic"))

(overridable_operator) @operator

; The names a block is given: `it` in map and filter, `err` in or
((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "err" "it"))

(pseudo_compile_time_identifier) @constant.builtin

(compile_time_if_expression
  condition: (reference_expression
    (identifier) @constant.builtin))

; Modules
(module_clause
  (identifier) @namespace)

(import_name
  (identifier) @namespace)

; Literals
[
  (c_string_literal)
  (interpreted_string_literal)
  (raw_string_literal)
] @string

(rune_literal) @constant.character

(escape_sequence) @constant.character.escape

[
  (interpolation_closing)
  (interpolation_opening)
] @punctuation.special

(format_specifier) @string.special

(int_literal) @constant.numeric.integer

(float_literal) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

[
  (nil)
  (none)
] @constant.builtin

(value_attribute
  (reference_expression
    (identifier) @attribute))

(label_reference) @label

(label_definition) @label

(line_comment) @comment.line

(block_comment) @comment.block

((line_comment)+ @comment.line.documentation
  .
  [
    (const_declaration)
    (enum_declaration)
    (function_declaration)
    (interface_declaration)
    (struct_declaration)
    (type_declaration)
  ])

(shebang) @keyword.directive

(hash_statement) @keyword.directive

; Keywords
[
  "asm"
  "defer"
  "sql"
  "unsafe"
] @keyword

[
  "go"
  "lock"
  "rlock"
  "spawn"
] @keyword.control

"fn" @keyword.function

[
  "const"
  "enum"
  "interface"
  "module"
  "struct"
  "type"
  "union"
] @keyword.storage.type

[
  "__global"
  "atomic"
  "implements"
  "shared"
  "static"
  "volatile"
  (mutability_modifiers)
  (struct_field_scope)
  (visibility_modifiers)
] @keyword.storage.modifier

[
  "!in"
  "!is"
  "as"
  "in"
  "is"
] @keyword.operator

(or_block
  "or" @keyword.control.exception)

[
  "$else"
  "$if"
  "else"
  "if"
  "match"
  "select"
] @keyword.control.conditional

[
  "$for"
  "break"
  "continue"
  "for"
] @keyword.control.repeat

(range_clause
  "in" @keyword.control.repeat)

[
  "return"
] @keyword.control.return

"goto" @keyword.control

"assert" @keyword.control.exception

"import" @keyword.control.import

(import_alias
  "as" @keyword.control.import)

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
  ".."
  "..."
  "/"
  "/="
  ":="
  "<"
  "<-"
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
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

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

(attribute
  [
    "@["
    "["
    "]"
  ] @attribute)

(map_type
  "map[" @type.builtin)
