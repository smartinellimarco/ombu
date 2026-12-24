; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_" "context" "self"))

; Types
((identifier) @type
  (#match? @type "^[A-Z]\\w*[a-z]\\w*$"))

(type
  (identifier) @type)

(field_type
  .
  (identifier) @namespace
  "."
  (identifier) @type)

(struct
  .
  (identifier) @type)

(polymorphic_parameters
  (identifier) @type.parameter)

((identifier) @type.builtin
  (#any-of? @type.builtin "any"
    "b16" "b32" "b64" "b8" "bool" "byte" "complex128" "complex32" "complex64" "complex_double"
    "complex_float" "cstring" "double" "f16" "f16be" "f16le" "f32" "f32be" "f32le" "f64" "f64be" "f64le"
    "float" "i128" "i128be" "i128le" "i16" "i16be" "i16le" "i32" "i32be" "i32le" "i64" "i64be" "i64le" "i8"
    "int" "quaternion128" "quaternion256" "quaternion64" "rawptr" "rune" "string" "typeid" "u128" "u128be"
    "u128le" "u16" "u16be" "u16le" "u32" "u32be" "u32le" "u64" "u64be" "u64le" "u8" "uint" "uintptr"))

(struct_declaration
  .
  (identifier) @type)

(struct_declaration
  (attributes)
  .
  (identifier) @type)

(enum_declaration
  .
  (identifier) @type)

(enum_declaration
  (attributes)
  .
  (identifier) @type)

(union_declaration
  .
  (identifier) @type)

(union_declaration
  (attributes)
  .
  (identifier) @type)

(bit_field_declaration
  .
  (identifier) @type)

(const_type_declaration
  .
  (identifier) @type)

(const_declaration
  .
  (identifier) @type
  .
  "::"
  .
  [
    (array_type)
    (bit_set_type)
    (distinct_type)
    (map_type)
    (pointer_type)
    (procedure_type)
  ])

(enum_declaration
  "{"
  (identifier) @type.enum.variant)

; Members and parameters
(member_expression
  (_)
  .
  "."
  .
  (identifier) @variable.other.member)

(member_expression
  .
  "."
  .
  (identifier) @type.enum.variant)

(field
  (identifier) @variable.other.member)

(struct_field
  .
  (identifier) @variable.other.member)

(parameter
  (identifier) @variable.parameter)

(default_parameter
  .
  (identifier) @variable.parameter)

(named_type
  .
  (identifier) @variable.parameter)

(named_argument
  .
  (identifier) @variable.parameter)

; Functions
(procedure_declaration
  .
  (identifier) @function)

(procedure_declaration
  (attributes)
  .
  (identifier) @function)

(overloaded_procedure_declaration
  .
  (identifier) @function)

(overloaded_procedure_declaration
  (attributes)
  .
  (identifier) @function)

(call_expression
  function: (identifier) @function)

; Maybe(Box(string)){}
(struct
  argument: (call_expression
    function: (identifier) @type))

((call_expression
  function: (identifier) @type.builtin)
  (#any-of? @type.builtin "any"
    "b16" "b32" "b64" "b8" "bool" "byte" "complex128" "complex32" "complex64" "complex_double"
    "complex_float" "cstring" "double" "f16" "f16be" "f16le" "f32" "f32be" "f32le" "f64" "f64be" "f64le"
    "float" "i128" "i128be" "i128le" "i16" "i16be" "i16le" "i32" "i32be" "i32le" "i64" "i64be" "i64le" "i8"
    "int" "quaternion128" "quaternion256" "quaternion64" "rawptr" "rune" "string" "typeid" "u128" "u128be"
    "u128le" "u16" "u16be" "u16le" "u32" "u32be" "u32le" "u64" "u64be" "u64le" "u8" "uint" "uintptr"))

(member_expression
  (identifier)
  "."
  (call_expression
    function: (identifier) @function.method))

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "abs"
    "align_of" "append" "append_elem" "append_elem_string" "append_elems" "append_nothing" "append_soa"
    "append_soa_elem" "append_soa_elems" "append_string" "assert" "assert_contextless" "assign_at"
    "assign_at_elem" "assign_at_elem_string" "assign_at_elems" "cap" "card" "clamp" "clear"
    "clear_dynamic_array" "clear_map" "clear_soa" "complex" "conj" "container_of" "copy" "copy_from_string"
    "copy_slice" "delete" "delete_cstring" "delete_dynamic_array" "delete_key" "delete_map" "delete_slice"
    "delete_soa" "delete_string" "expand_values" "free" "free_all" "imag" "init_global_temporary_allocator"
    "inject_at" "inject_at_elem" "inject_at_elem_string" "inject_at_elems" "jmag" "kmag" "len" "make"
    "make_dynamic_array" "make_dynamic_array_len" "make_dynamic_array_len_cap" "make_map"
    "make_multi_pointer" "make_slice" "make_soa" "make_soa_aligned" "make_soa_dynamic_array"
    "make_soa_dynamic_array_len" "make_soa_dynamic_array_len_cap" "make_soa_slice" "map_insert"
    "map_upsert" "max" "min" "new_clone" "non_zero_append" "non_zero_append_elem"
    "non_zero_append_elem_string" "non_zero_append_elems" "non_zero_append_soa_elem"
    "non_zero_append_soa_elems" "non_zero_reserve" "non_zero_reserve_dynamic_array" "non_zero_reserve_soa"
    "non_zero_resize" "non_zero_resize_dynamic_array" "non_zero_resize_soa" "offset_of"
    "offset_of_by_string" "offset_of_member" "offset_of_selector" "ordered_remove" "panic"
    "panic_contextless" "pop" "pop_front" "pop_front_safe" "pop_safe" "raw_data"
    "raw_soa_footer_dynamic_array" "raw_soa_footer_slice" "real" "remove_range" "reserve"
    "reserve_dynamic_array" "reserve_map" "reserve_soa" "resize" "resize_dynamic_array" "resize_soa"
    "shrink" "shrink_map" "size_of" "soa_unzip" "soa_zip" "swizzle" "type_info_of" "type_of" "typeid_of"
    "unimplemented" "unimplemented_contextless" "unordered_remove" "unordered_remove_soa"))

; Packages
(package_declaration
  (identifier) @namespace)

(import_declaration
  alias: (identifier) @namespace)

(foreign_block
  (identifier) @namespace)

(using_statement
  (identifier) @namespace)

; Attributes and #directives
(attribute
  "@" @attribute)

(attribute
  (identifier) @attribute)

[
  (build_tag)
  (tag)
] @keyword.directive

(calling_convention) @string.special

(label_statement
  (identifier) @label
  ":")

(break_statement
  (identifier) @label)

(continue_statement
  (identifier) @label)

; Literals
(string) @string

(import_declaration
  (string) @string.special.path)

(character) @constant.character

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  (nil)
  (uninitialized)
] @constant.builtin

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))

(block_comment) @comment.block

; Keywords
"defer" @keyword

[
  "asm"
  "proc"
] @keyword.function

[
  "bit_field"
  "bit_set"
  "enum"
  "map"
  "matrix"
  "package"
  "struct"
  "union"
] @keyword.storage.type

[
  "distinct"
  "dynamic"
  "foreign"
  "using"
] @keyword.storage.modifier

[
  "auto_cast"
  "cast"
  "in"
  "not_in"
  "or_else"
  "transmute"
] @keyword.operator

[
  "case"
  "else"
  "if"
  "switch"
  "when"
  "where"
  (fallthrough_statement)
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "or_break"
  "or_continue"
] @keyword.control.repeat

(for_statement
  "in" @keyword.control.repeat)

[
  "or_return"
  "return"
] @keyword.control.return

"import" @keyword.control.import

(import_declaration
  "foreign" @keyword.control.import)

; Signs
[
  "!"
  "!="
  "%"
  "%%"
  "%="
  "%%="
  "&"
  "&&"
  "&&="
  "&="
  "&~"
  "&~="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  ".."
  "..."
  "..<"
  "..="
  "/"
  "/="
  ":="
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
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
  "~"
  "~="
] @operator

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

(ternary_expression
  [
    "else"
    "if"
    "when"
  ] @keyword.control.conditional)

[
  ","
  "."
  "::"
  ";"
] @punctuation.delimiter

":" @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "$"
] @punctuation.special

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
