; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; What a directive says is written without a name of its own: the whole has its color, and its parts have theirs above
[
  (assembl_directive_absolute)
  (assembl_directive_common)
  (assembl_directive_cpu)
  (assembl_directive_defaults)
  (assembl_directive_floathandling)
  (assembl_directive_map)
  (assembl_directive_org)
  (assembl_directive_primitive_absolute)
  (assembl_directive_primitive_common)
  (assembl_directive_primitive_cpu)
  (assembl_directive_primitive_defaults)
  (assembl_directive_primitive_floathandling)
  (assembl_directive_primitive_map)
  (assembl_directive_primitive_org)
  (assembl_directive_primitive_sectalign)
  (assembl_directive_primitive_sections)
  (assembl_directive_primitive_symbolfixes)
  (assembl_directive_primitive_symbols)
  (assembl_directive_primitive_target)
  (assembl_directive_primitive_warning)
  (assembl_directive_sectalign)
  (assembl_directive_sections)
  (assembl_directive_symbolfixes)
  (assembl_directive_symbols)
  (assembl_directive_target)
  (assembl_directive_warning)
  (preproc_alias)
  (preproc_arg)
  (preproc_clear)
  (preproc_def)
  (preproc_depend)
  (preproc_function_def)
  (preproc_if)
  (preproc_include)
  (preproc_line)
  (preproc_local)
  (preproc_multiline_macro)
  (preproc_multiline_unmacro)
  (preproc_pathsearch)
  (preproc_pop)
  (preproc_pragma)
  (preproc_push)
  (preproc_rep_loop)
  (preproc_repl)
  (preproc_reporting)
  (preproc_rotate)
  (preproc_stacksize)
  (preproc_undef)
  (preproc_use)
  (struc_declaration)
  (struc_instance)
] @keyword.directive

[
  (preproc_include)
  (preproc_use)
  (preproc_depend)
  (preproc_pathsearch)
] @keyword.control.import

(preproc_if) @keyword.control.conditional

(preproc_rep_loop) @keyword.control.repeat

[
  (pseudo_instruction_alignx_macro)
  (pseudo_instruction_dx)
  (pseudo_instruction_equ_command)
  (pseudo_instruction_incbin_command)
  (pseudo_instruction_resx)
  (pseudo_instruction_times_prefix)
] @keyword.storage.type

(word) @variable

((word) @constant
  (#match? @constant "^[A-Z_][?A-Z_0-9]+$"))

((word) @constant.builtin
  (#match? @constant.builtin "^__\\?[A-Za-z_0-9]+\\?__$"))

; Labels, and what jumps to them
(label
  name: (word) @label)

(assembl_directive_symbols
  name: (word) @label)

(assembl_directive_sections
  name: (word) @namespace)

((actual_instruction
  instruction: (word) @_jump
  operands: (operands
    (operand
      (word) @label)))
  (#match? @_jump "(?i)^(call|j[a-z]+|loop[a-z]*)$"))

((actual_instruction
  instruction: (word) @_jump
  operands: (operands
    (operand
      (word) @function)))
  (#match? @_jump "(?i)^call$"))

; Instructions
(actual_instruction
  instruction: (word) @keyword.operator)

(instruction_prefix) @keyword.storage.modifier

(size_hint) @type.builtin

(effective_address
  hint: _ @keyword.storage.modifier)

(register) @variable.builtin

[
  (line_here_token)
  (section_here_token)
] @variable.builtin

; Macros
[
  (preproc_def
    name: (word) @constant)
  (preproc_undef
    name: (word) @constant)
]

[
  (preproc_function_def
    name: (word) @function.macro)
  (preproc_multiline_macro
    name: (word) @function.macro)
  (call_syntax_expression
    base: (word) @function.macro)
]

(preproc_function_def_parameters
  (word) @variable.parameter)

(preproc_expression) @variable.parameter

(preproc_multiline_macro_arg_spec) @constant.numeric.integer

[
  (struc_declaration
    name: (word) @type)
  (struc_instance
    name: (word) @type)
]

(preproc_arg) @none

; Literals
(string_literal) @string

[
  (preproc_depend
    path: (_) @string.special.path)
  (preproc_include
    path: (_) @string.special.path)
]

[
  (number_literal)
  (packed_bcd_literal)
] @constant.numeric.integer

(float_literal) @constant.numeric.float

; Signs
[
  (binary_expression
    operator: _ @operator)
  (unary_expression
    operator: _ @operator)
  (conditional_expression
    [
      "?"
      ":"
    ] @operator)
]

[
  ","
  ":"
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
