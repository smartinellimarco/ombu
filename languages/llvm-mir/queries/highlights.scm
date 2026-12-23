; From Helix (MPL-2.0).

[
  (constant_pool_index)
  (external_symbol)
  (global_var)
  (ir_block)
  (ir_local_var)
  (jump_table_index)
  (stack_object)
  (var)
] @variable

(physical_register) @variable.builtin

(subregister
  (identifier) @variable.other.member)

(argument
  (machine_operand
    (identifier) @constant))

(registerclass) @type

(registerclass
  (identifier) @type)

(low_level_type) @type

[
  (immediate_type)
  (primitive_type)
] @type.builtin

[
  (bb_ref)
  (label)
] @label

(label
  (identifier) @label)

(metadata_ref) @label

(instruction
  name: _ @keyword.operator)

[
  "Cold"
  "CustomRegMask"
  "Exception"
  "bb_id"
  "bbsections"
  "blockaddress"
  "call-entry"
  "call-frame-size"
  "cfi-type"
  "constant-pool"
  "custom"
  "dbg-instr-ref"
  "debug-instr-number"
  "debug-location"
  "def_cfa"
  "def_cfa_register"
  "ehfunclet-entry"
  "escape"
  "floatpred"
  "from"
  "got"
  "heap-alloc-marker"
  "inlineasm-br-indirect-target"
  "intpred"
  "into"
  "intrinsic"
  "ir-block-address-taken"
  "jump-table"
  "landing-pad"
  "liveins"
  "liveout"
  "llvm_def_aspace_cfa"
  "load"
  "machine-block-address-taken"
  "mcsymbol"
  "mmra"
  "negate_ra_sign_state"
  "offset"
  "on"
  "pcsections"
  "post-instr-symbol"
  "pre-instr-symbol"
  "register"
  "rel_offset"
  "remember_state"
  "restore"
  "restore_state"
  "same_value"
  "shufflemask"
  "stack"
  "store"
  "successors"
  "target-flags"
  "target-index"
  "tied-def"
  "undefined"
  "window_save"
] @keyword

[
  "addrspace"
  "align"
  "basealign"
  "syncscope"
  "vscale"
  (atomic_ordering)
  (float_keyword)
  (instruction_flag)
  (memory_operand_flag)
  (register_flag)
] @keyword.storage.modifier

[
  (floatpred)
  (intpred)
] @keyword.storage.modifier

; Literals
(string) @string

(number) @constant.numeric.integer

(float) @constant.numeric.float

[
  "false"
  "true"
] @constant.builtin.boolean

[
  "_"
  "null"
  "unknown-address"
  "unknown-size"
] @constant.builtin

[
  "!"
  "*"
  "+"
  "-"
  "="
  "x"
  "|"
] @operator

[
  ","
  "."
  ":"
  "::"
] @punctuation.delimiter

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

(multiline_comment) @comment.block
