(identifier) @variable

; Directives
[
  "@"
  ".alias"
  ".code_block"
  ".file"
  ".ir_name"
  ".loc"
  ".loc_intermediate"
  ".metadata"
  ".metadata_domain"
  ".metadata_index"
  ".metadata_label"
  ".metadata_section"
  ".nv_intermediate_source_section"
  ".pragma"
  ".section"
  ".source_begin"
  ".source_end"
  ".sourceFileName"
  ".target"
  "function_name"
  "inlined_at"
  (dwarf)
  (preproc)
  (setting)
] @keyword.directive

(target
  (identifier) @constant.builtin)

(section_name) @namespace

(section_type) @attribute

(file
  (string) @string.special.path)

; Functions
[
  ".branchtargets"
  ".callprototype"
  ".calltargets"
  ".entry"
  ".func"
] @keyword.function

(function
  name: (identifier) @function)

(alias
  [
    name: (identifier)
    value: (identifier)
  ] @function)

(parameter
  name: (identifier) @variable.parameter)

; Variables
[
  ".align"
  ".attribute"
  ".managed"
  ".unified"
  (linkage)
  (pointer)
  (space)
] @keyword.storage.modifier

(type) @type.builtin

[
  (component)
  (field)
] @variable.other.member

; The registers that the machine brings
((identifier) @variable.builtin
  (#match? @variable.builtin "^(WARP_SZ|%(aggr_smem_size|clock(64|_hi)?|(cluster_)?(ctaid|ctarank|nctaid|nctarank)|n?clusterid|current_graph_exec|dynamic_smem_size|envreg\\d+|globaltimer(_hi|_lo)?|gridid|is_explicit_cluster|laneid|lanemask_(eq|ge|gt|le|lt)|locality_domain_(id|supplemental_sm)|n?(smid|tid|warpid)|perctamemory(offset|size)|pm\\d+(_64)?|reserved_smem_offset_\\w+|total_smem_size))$"))

; Instructions
(opcode) @keyword.operator

((opcode) @keyword.control
  (#any-of? @keyword.control "bra" "brx"))

((opcode) @keyword.control.return
  (#any-of? @keyword.control.return "exit" "ret" "trap"))

((opcode) @function.builtin
  (#eq? @function.builtin "call"))

(modifier) @attribute

(guard
  "@" @keyword.control.conditional)

(guard
  "!" @operator)

(label
  name: (identifier) @label)

(targets
  name: (identifier) @label)

((instruction
  name: (opcode) @_name
  .
  [
    (modifier)
    (type)
  ]*
  .
  (identifier) @label)
  (#eq? @_name "bra"))

((instruction
  name: (opcode) @_name
  .
  (modifier)*
  .
  (tuple)?
  .
  (identifier) @function)
  (#eq? @_name "call"))

(call
  function: (identifier) @function.builtin)

; Literals
(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^(0[dDfF][0-9a-fA-F]{8,}|[0-9]*[.].*|[0-9]+[eE].*)$"))

(string) @string

(escape_sequence) @constant.character.escape

; Signs
(binary_expression
  operator: _ @operator)

(unary_expression
  operator: _ @operator)

(unary_expression
  operator: (type) @type.builtin)

(conditional
  [
    ":"
    "?"
  ] @operator)

"=" @operator

[
  ","
  ":"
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

(range
  [
    "<"
    ">"
  ] @punctuation.bracket)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
