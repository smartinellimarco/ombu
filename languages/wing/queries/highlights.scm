; From nvim-treesitter (Apache-2.0).

[
  (identifier)
  (reference_identifier)
] @variable

((reference_identifier) @variable.builtin
  (#eq? @variable.builtin "this"))

((reference_identifier) @type
  (#match? @type "^[A-Z]"))

((reference_identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

; The `super` in them, that is no node
[
  (super_call)
  (super_constructor_statement)
] @variable.builtin

; Types

(type_identifier) @type

(custom_type
  (type_identifier) @namespace
  .
  ".")

[
  (builtin_type)
  (json_container_type)
  "Array"
  "Map"
  "MutArray"
  "MutMap"
  "MutSet"
  "Promise"
  "Set"
] @type.builtin

(class_definition
  name: (identifier) @type)

(struct_definition
  name: (identifier) @type)

(interface_definition
  name: (identifier) @type)

(enum_definition
  enum_name: (identifier) @type)

(enum_field) @type.enum.variant

(new_expression
  class: (custom_type
    (type_identifier) @constructor
    .))

; Members and parameters

(member_identifier) @variable.other.member

((nested_identifier
  object: (reference
    (reference_identifier) @_type)
  property: (member_identifier) @type.enum.variant)
  (#match? @_type "^[A-Z]")
  (#match? @type.enum.variant "^[A-Z]"))

(class_field
  name: (identifier) @variable.other.member)

(struct_field
  name: (identifier) @variable.other.member)

(struct_literal_member
  .
  (identifier) @variable.other.member
  .
  ":")

(keyword_argument_key) @variable.parameter

(parameter_definition
  name: (identifier) @variable.parameter)

(import_statement
  module_name: (identifier) @namespace)

(import_statement
  alias: (identifier) @namespace)

(lift_qualification
  ops: (identifier) @function.method)

(intrinsic_identifier) @constant.builtin

; Functions

(method_definition
  name: (identifier) @function.method)

(call
  caller: (reference
    (reference_identifier) @function))

((call
  caller: (reference
    (reference_identifier) @function.builtin))
  (#any-of? @function.builtin "assert" "log" "nodeof" "unsafeCast"))

(call
  caller: (reference
    (nested_identifier
      property: (member_identifier) @function.method)))

(super_call
  method: (identifier) @function.method)

(intrinsic
  name: (intrinsic_identifier) @function.builtin
  args: (_))

(intrinsic
  name: (intrinsic_identifier) @function.builtin
  type: (_))

; Literals

[
  (non_interpolated_string)
  (string)
] @string

(escape_sequence) @constant.character.escape

(template_substitution) @none

(import_statement
  module_name: (string) @string.special.path)

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(json_literal_member
  .
  [
    (identifier)
    (string)
  ] @variable.other.member
  .
  ":")

(duration) @constant.numeric

[
  "d"
  "h"
  "m"
  "mo"
  "ms"
  "s"
  "y"
] @constant.numeric

(bool) @constant.builtin.boolean

(nil_value) @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

(doc) @comment.line.documentation

; Keywords

[
  "extends"
  "impl"
  "lift"
  "test"
] @keyword

[
  "class"
  "enum"
  "interface"
  "let"
  "struct"
] @keyword.storage.type

[
  "extern"
  (access_modifier)
  (phase_specifier)
  (reassignable)
  (static)
] @keyword.storage.modifier

[
  "as"
  "in"
  "new"
] @keyword.operator

(initializer
  "new" @constructor)

"bring" @keyword.control.import

(import_statement
  "as" @keyword.control.import)

[
  "await"
  "defer"
] @keyword.control

[
  "else"
  "if"
] @keyword.control.conditional

[
  "break"
  "continue"
  "for"
  "while"
] @keyword.control.repeat

(for_in_loop
  "in" @keyword.control.repeat)

"return" @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

; Signs

[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "**"
  "+"
  "-"
  "--"
  ".."
  "/"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "?"
  "??"
  "\\"
  "||"
  (assignment_operator)
  (inclusive_range)
  (variadic)
] @operator

[
  ","
  "."
  ":"
  ";"
  (accessor)
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  (immutable_container_type
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (mutable_container_type
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

(template_substitution
  [
    "{"
    "}"
  ] @punctuation.special)
