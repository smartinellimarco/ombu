; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Types
(class_identifier
  (identifier) @type)

(class_identifier
  "L" @type)

((class_identifier
  .
  (identifier) @_root
  (identifier) @type.builtin)
  (#any-of? @_root "android" "dalvik" "java" "kotlin" "kotlinx"))

((class_identifier
  .
  (identifier) @type.builtin)
  (#any-of? @type.builtin "android" "dalvik" "java" "kotlin" "kotlinx"))

(primitive_type) @type.builtin

; Methods
(method_identifier) @function.method

((method_identifier) @constructor
  (#any-of? @constructor "<clinit>" "<init>"))

(custom_invoke
  .
  (identifier) @function.method)

; Fields
[
  (annotation_key)
  (field_identifier)
] @variable.other.member

((field_identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(enum_reference
  (field_identifier) @type.enum.variant)

; Registers: `v0` is the method's own, `p0` a parameter
(variable) @variable

[
  (parameter)
  (param_identifier)
] @variable.parameter

((parameter) @variable.builtin
  (#eq? @variable.builtin "p0"))

(local_directive
  (identifier) @variable)

[
  (jmp_label)
  (label)
] @label

; Instructions
(opcode) @function.builtin

((opcode) @keyword.control.return
  (#match? @keyword.control.return "^return"))

((opcode) @keyword.control.conditional
  (#match? @keyword.control.conditional "^(if|cmp|packed-switch|sparse-switch)"))

((opcode) @keyword.control
  (#match? @keyword.control "^goto"))

((opcode) @keyword.control.exception
  (#eq? @keyword.control.exception "throw"))

; Literals
(string) @string

(source_directive
  (string) @string.special.path)

(character) @constant.character

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

[
  (float)
  (Infinity)
  (NaN)
] @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

(comment) @comment.line

; Directives
[
  ".class"
  ".field"
  ".implements"
  ".super"
  "constructor"
] @keyword.storage.type

".method" @keyword.function

".end method" @keyword.function

[
  ".annotation"
  ".array-data"
  ".enum"
  ".line"
  ".local"
  ".locals"
  ".packed-switch"
  ".param"
  ".parameter"
  ".registers"
  ".sparse-switch"
  ".subannotation"
  ".restart local"
  ".end annotation"
  ".end array-data"
  ".end field"
  ".end local"
  ".end packed-switch"
  ".end param"
  ".end parameter"
  ".end sparse-switch"
  ".end subannotation"
  (epilogue_directive)
  (prologue_directive)
] @keyword.directive

".source" @keyword.control.import

[
  ".catch"
  ".catchall"
] @keyword.control.exception

[
  (access_modifier)
  (annotation_visibility)
] @keyword.storage.modifier

; Signs
[
  "->"
  ".."
  "="
] @operator

[
  ","
  "/"
  ":"
  ";"
  "@"
] @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(array_type
  "[" @punctuation.bracket)
