; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(field_identifier) @variable.other.member

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "any"
    "bool" "byte" "byteptr" "char" "charptr" "f32" "f64" "i128" "i16" "i32" "i64" "i8" "int" "isize"
    "map" "rune" "string" "type" "u128" "u16" "u32" "u64" "u8" "uint" "usize" "voidptr"))

(type_parameter
  name: (type_identifier) @type.parameter)

(foreign_name) @type

((foreign_name) @constant
  (#match? @constant "\\.[A-Z][A-Z0-9_]*$"))

(argument_list
  (foreign_name) @constant)

(lifetime) @label

[
  "chan"
  "map"
  "thread"
  "typeof"
] @type.builtin

; $int, $struct
(comptime_name) @type.builtin

; Modules
(module_clause
  name: (identifier) @namespace)

(import_path
  (identifier) @namespace)

(import_declaration
  alias: (identifier) @namespace)

(qualified_type
  module: (identifier) @namespace)

(qualified_type
  module: (selector_expression
    operand: (identifier) @namespace
    field: (field_identifier) @namespace))

; Values with a name of their own
(const_definition
  name: [
    (foreign_name)
    (identifier)
  ] @constant)

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(enum_member
  name: (field_identifier) @type.enum.variant)

(named_variant
  name: (type_identifier) @type.enum.variant)

(enum_fetch
  name: (field_identifier) @type.enum.variant)

(selector_expression
  operand: [
    (qualified_type)
    (type_identifier)
  ]
  field: (field_identifier) @type.enum.variant)

(pseudo_variable) @constant.builtin

; $if linux { … }, $if !windows && debug ? { … }
(if_expression
  "$if"
  condition: [
    (identifier) @constant.builtin
    (option_propagation_expression
      (identifier) @constant.builtin)
    (unary_expression
      operand: [
        (identifier) @constant.builtin
        (option_propagation_expression
          (identifier) @constant.builtin)
      ])
    (binary_expression
      [
        (identifier) @constant.builtin
        (option_propagation_expression
          (identifier) @constant.builtin)
        (unary_expression
          operand: [
            (identifier) @constant.builtin
            (option_propagation_expression
              (identifier) @constant.builtin)
          ])
      ])
  ])

; Parameters
(parameter_declaration
  name: (identifier) @variable.parameter)

(receiver
  name: (identifier) @variable.parameter)

(short_lambda
  (identifier) @variable.parameter)

(short_lambda
  body: (identifier) @variable)

; Functions
(function_declaration
  name: [
    (foreign_name)
    (identifier)
  ] @function)

(function_declaration
  receiver: (receiver)
  name: (identifier) @function.method)

; fn Color.parse()
(function_declaration
  type: (type_identifier)
  name: (identifier) @function.method)

(method_declaration
  name: (field_identifier) @function.method)

(operator_name) @operator

(call_expression
  function: [
    (foreign_name)
    (identifier)
    (index_expression
      operand: (identifier))
  ] @function)

(call_expression
  function: (selector_expression
    field: (field_identifier) @function.method))

(call_expression
  function: (index_expression
    operand: (selector_expression
      field: (field_identifier) @function.method)))

(call_expression
  function: (comptime_name) @function.macro)

(comptime_type
  (comptime_name) @function.macro)

(comptime_field
  (comptime_name) @function.macro)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "__offsetof"
    "_likely_" "_unlikely_" "arguments" "copy" "dump" "eprint" "eprintln" "exit" "flush_stderr"
    "flush_stdout" "free" "isnil" "isreftype" "malloc" "memdup" "print" "print_backtrace" "println"
    "sizeof" "typeof" "vcalloc" "vmemcpy" "vmemset"))

((call_expression
  function: (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "error" "error_with_code" "panic"))

; The names a block is given: `it` in map and filter, `err` in or
((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "err" "it"))

; Attributes
(attribute_name
  (identifier) @attribute)

(label_name
  (identifier) @label)

; asm
(asm_instruction
  name: (identifier) @function.builtin)

(asm_instruction
  label: [
    (identifier)
    (int_literal)
  ] @label)

(asm_statement
  modifier: (identifier) @type.builtin)

; Literals
[
  (c_string_literal)
  (interpreted_string_literal)
  (raw_string_literal)
] @string

(rune_literal) @constant.character

(escape_sequence) @constant.character.escape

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

; Comments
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

(hash_line) @keyword.directive

; Keywords
[
  "asm"
  "defer"
  "sql"
  "unsafe"
] @keyword

(contract
  [
    "decreases"
    "ensures"
    "modifies"
    "requires"
  ] @keyword)

(comptime_block
  (comptime_name) @keyword)

[
  "go"
  "goto"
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
  "comptime"
  "implements"
  "pub"
  (field_scope)
  (modifier)
] @keyword.storage.modifier

(asm_statement
  "volatile" @keyword.storage.modifier)

(field_declaration
  [
    "mut"
    "volatile"
  ] @keyword.storage.modifier)

[
  "!in"
  "!is"
  "as"
  "in"
  "is"
] @keyword.operator

[
  "$else"
  "$if"
  "$match"
  "else"
  "if"
  "match"
  "select"
] @keyword.control.conditional

(attribute
  "if" @attribute)

(sql_keyword
  _ @keyword)

[
  "$for"
  "break"
  "continue"
  "for"
] @keyword.control.repeat

(range_clause
  "in" @keyword.control.repeat)

"return" @keyword.control.return

[
  "assert"
  "or"
] @keyword.control.exception

"import" @keyword.control.import

(import_declaration
  "as" @keyword.control.import)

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
  "**"
  "**="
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
  "||="
  "~"
  (asm_operator)
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "#["
  "$("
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

(string_interpolation
  [
    "${"
    "}"
  ] @punctuation.special)
