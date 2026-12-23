; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; Types
(type
  (identifier) @type)

[
  (enum_definition
    (identifier) @type.enum)
  (struct_definition
    (identifier) @type)
  (trait
    (identifier) @type)
  (type_alias
    .
    (identifier) @type)
]

(generic_param
  (identifier) @type.parameter)

(generic_param
  "#"
  (identifier) @type.builtin
  (identifier) @type.parameter)

(enum_member
  (identifier) @type.enum.variant)

(builtin_type) @type.builtin

((identifier) @type.builtin
  (#any-of? @type.builtin "Entity" "Fn" "Memory" "Option" "Pipeline"))

((identifier) @type.enum.variant.builtin
  (#any-of? @type.enum.variant.builtin "None" "Some"))

; Paths
(scoped_identifier
  path: (identifier) @namespace)

(scoped_identifier
  path: (scoped_identifier
    name: (identifier) @namespace))

((scoped_identifier
  path: (identifier) @type.enum)
  (#match? @type.enum "^[A-Z]"))

(scoped_identifier
  name: (identifier) @type.enum.variant
  (#match? @type.enum.variant "^[A-Z]"))

(use
  (scoped_identifier
    name: (identifier) @type)
  (#match? @type "^[A-Z]"))

(mod
  (identifier) @namespace)

; Units
[
  (extern_unit_declaration
    (identifier) @function)
  (unit_declaration
    (identifier) @function)
  (unit_definition
    (identifier) @function)
]

(function_call
  .
  (identifier) @function)

(function_call
  .
  (scoped_identifier
    name: (identifier) @function))

((function_call
  .
  (identifier) @type.enum.variant)
  (#match? @type.enum.variant "^[A-Z]"))

(method_call
  name: (identifier) @function.method)

[
  (entity_instance
    (identifier) @function)
  (pipeline_instance
    (identifier) @function)
]

(op_custom_infix) @function

(op_custom_infix
  (identifier) @function)

; Parameters and members
(typed_parameter
  (parameter
    (identifier) @variable.parameter))

(braced_parameter_list
  (typed_parameter
    (parameter
      (identifier) @variable.other.member)))

(field_access
  (_)
  (identifier) @variable.other.member)

(self) @variable.builtin

((identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

; Stages
[
  (label)
  (label_ref)
  (pipeline_stage_name)
  (pipeline_stage_name
    (identifier) @label)
  (stage_reference
    stage: (identifier) @label)
]

; Attributes
(attribute
  [
    "#"
    "["
    "]"
  ] @attribute)

[
  (attribute
    (identifier) @attribute)
  (attribute_call
    .
    (identifier) @attribute)
  (attribute_assign
    .
    (identifier) @attribute)
]

; Literals
(bool_literal) @constant.builtin.boolean

(int_literal) @constant.numeric.integer

(char_literal) @constant.character

(string_literal) @string

; Keywords
[
  "entity"
  "fn"
  "pipeline"
] @keyword.function

[
  "decl"
  "enum"
  "impl"
  "let"
  "mod"
  "reg"
  "struct"
  "trait"
  "type"
] @keyword.storage.type

[
  (visibility)
  "extern"
  "inout"
  "inv"
  "port"
  "unsafe"
] @keyword.storage.modifier

[
  "assert"
  "initial"
  "reset"
  "set"
  "stage"
  "where"
] @keyword

(stage_reference
  ")." @punctuation.bracket)

(generic_param
  "#" @operator)

(tuple_index
  "#" @punctuation.delimiter)

(label
  "'" @label)

"wire" @keyword.storage.modifier

(pipeline_reg_marker
  "reg" @keyword)

"use" @keyword.control.import

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

(impl
  "for" @keyword)

[
  "as"
  "inst"
] @keyword.operator

"gen" @keyword.directive

; Signs
[
  (op_add)
  (op_bitwise_and)
  (op_bitwise_or)
  (op_bitwise_xor)
  (op_div)
  (op_equals)
  (op_ge)
  (op_gt)
  (op_le)
  (op_logical_and)
  (op_logical_or)
  (op_lshift)
  (op_lt)
  (op_mod)
  (op_mul)
  (op_ne)
  (op_rshift)
  (op_sub)
  (op_wadd)
  (op_wlshift)
  (op_wmul)
  (op_wrshift)
  (op_wsub)
] @operator

[
  "!"
  "&"
  "*"
  "+"
  "-"
  "->"
  "<"
  "="
  "=>"
  ">"
  "|"
  "~"
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "$("
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  (generic_list
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (generic_parameters
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (turbofish
    ">" @punctuation.bracket)
]

(turbofish
  "::<" @punctuation.bracket)

(line_comment) @comment.line

(block_comment) @comment.block

(doc_comment) @comment.line.documentation
