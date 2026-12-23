; From Helix (MPL-2.0).

; Names, by what is named
(identifier) @variable

[
  (module_field_func
    identifier: (identifier) @function)
  (import_desc_func_type
    (identifier) @function)
  (import_desc_type_use
    (identifier) @function)
  (export_desc_func
    (index
      (identifier) @function))
  (module_field_start
    (index
      (identifier) @function))
  (module_field_elem
    (index
      (identifier) @function))
]

[
  (module_field_type
    identifier: (identifier) @type)
  (type_use
    (index
      (identifier) @type))
]

(module
  .
  "("
  .
  "module"
  .
  (identifier) @namespace)

(func_type_params_one
  (identifier) @variable.parameter)

[
  (block_block
    (identifier) @label)
  (block_if
    (identifier) @label)
  (block_loop
    (identifier) @label)
  (expr1_block
    (identifier) @label)
  (expr1_if
    (identifier) @label)
  (expr1_loop
    (identifier) @label)
]

((instr_plain
  (op_index) @_op
  (index
    (identifier) @function))
  (#any-of? @_op "call" "ref.func" "return_call"))

((instr_plain
  (op_index) @_op
  (index
    (identifier) @label))
  (#any-of? @_op "br" "br_if"))

(instr_plain
  "br_table"
  (index
    (identifier) @label))

; Types
[
  (num_type_f32)
  (num_type_f64)
  (num_type_i32)
  (num_type_i64)
  (num_type_v128)
  (ref_kind)
  (ref_type)
  (elem_kind)
] @type.builtin

; Instructions
[
  (op_index)
  (op_index_opt)
  (op_index_opt_offset_opt_align_opt)
  (op_nullary)
  (op_simd_offset_opt_align_opt)
  (pat00)
  (pat01)
  ".shuffle"
  "br_table"
  "call_indirect"
  "extract_lane"
  "func.bind"
  "ref.extern"
  "ref.null"
  "replace_lane"
  "select"
  "table.copy"
  "table.init"
  "v128.const"
] @keyword.operator

[
  "f32x4"
  "f64x2"
  "i16x8"
  "i32x4"
  "i64x2"
  "i8x16"
] @type.builtin

[
  "align"
  "offset"
] @variable.parameter

; What a module has
[
  "data"
  "declare"
  "elem"
  "global"
  "item"
  "local"
  "memory"
  "module"
  "start"
  "table"
  "type"
] @keyword.storage.type

[
  "func"
  "param"
  "result"
] @keyword.function

[
  "mut"
  (share)
] @keyword.storage.modifier

[
  "export"
  "import"
] @keyword.control.import

[
  "block"
  "end"
  "let"
] @keyword.control

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

(block_if
  "end" @keyword.control.conditional)

"loop" @keyword.control.repeat

(block_loop
  "end" @keyword.control.repeat)

; Literals
[
  (name)
  (string)
] @string

(escape_sequence) @constant.character.escape

[
  (align_offset_value)
  (dec_nat)
  (hex_nat)
] @constant.numeric.integer

[
  (dec_float)
  (hex_float)
  (nan)
  "inf"
] @constant.numeric.float

"=" @operator

[
  "("
  ")"
] @punctuation.bracket

; (@name "x")
(annotation) @attribute

(comment_line) @comment.line

(comment_block) @comment.block
