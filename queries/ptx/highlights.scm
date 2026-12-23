; From Helix (MPL-2.0).

(identifier) @variable

; Directives
[
  (address_size_directive)
  (file_directive)
  (pragma_directive)
  (section_directive)
  (target_directive)
  (version_directive)
] @keyword.directive

[
  ".address_size"
  ".file"
  ".pragma"
  ".section"
  ".target"
  ".version"
] @keyword.directive

[
  ".entry"
  ".func"
] @keyword.function

(visibility_directive) @keyword.storage.modifier

[
  (memory_space)
  ".const"
  ".global"
  ".local"
  ".param"
  ".shared"
  ".tex"
] @keyword.storage.modifier

(target_spec) @constant.builtin

(section_spec) @namespace

[
  (entry_declaration
    (identifier) @function)
  (func_declaration
    (identifier) @function)
]

; Instructions
(opcode) @keyword.operator

(instruction_modifier) @type.builtin

(data_type) @type.builtin

[
  ".b8"
  ".b16"
  ".b32"
  ".b64"
  ".f16"
  ".f16x2"
  ".f32"
  ".f64"
  ".pred"
  ".s8"
  ".s16"
  ".s32"
  ".s64"
  ".u8"
  ".u16"
  ".u32"
  ".u64"
] @type.builtin

(register) @variable.builtin

(label) @label

; Literals
(number) @constant.numeric.integer

(float_literal) @constant.numeric.float

(string) @string

[
  "+"
  "="
  "@"
] @operator

[
  ","
  ":"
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

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
