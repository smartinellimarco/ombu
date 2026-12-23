; From nvim-treesitter (Apache-2.0).

(identifier) @variable

; Types

(scoped_name
  (identifier) @type)

(scoped_name
  (scoped_name
    (identifier) @namespace))

(template_type
  (identifier) @type)

[
  (any_const_type)
  (any_type)
  (boolean_type)
  (char_type)
  (fixed_pt_const_type)
  (floating_pt_type)
  (object_type)
  (octet_type)
  (signed_long_int)
  (signed_longlong_int)
  (signed_short_int)
  (signed_tiny_int)
  (unsigned_long_int)
  (unsigned_longlong_int)
  (unsigned_short_int)
  (unsigned_tiny_int)
  (value_base_type)
  (wide_char_type)
] @type.builtin

[
  "Object"
  "fixed"
  "map"
  "sequence"
  "string"
  "void"
  "wstring"
] @type.builtin

(annotation_dcl
  (identifier) @attribute)

[
  (bitmask_dcl
    (identifier) @type)
  (bitset_dcl
    (identifier) @type)
  (component_forward_dcl
    (identifier) @type)
  (component_header
    (identifier) @type)
  (connector_header
    (identifier) @type)
  (enum_dcl
    (identifier) @type)
  (event_abs_def
    (identifier) @type)
  (event_forward_dcl
    (identifier) @type)
  (event_header
    (identifier) @type)
  (except_dcl
    (identifier) @type)
  (home_header
    (identifier) @type)
  (interface_forward_dcl
    (identifier) @type)
  (interface_header
    (identifier) @type)
  (native_dcl
    (simple_declarator
      (identifier) @type))
  (porttype_def
    (identifier) @type)
  (porttype_forward_dcl
    (identifier) @type)
  (struct_def
    (identifier) @type)
  (struct_forward_dcl
    (identifier) @type)
  (union_def
    (identifier) @type)
  (union_forward_dcl
    (identifier) @type)
  (value_abs_def
    (identifier) @type)
  (value_box_def
    (identifier) @type)
  (value_forward_dcl
    (identifier) @type)
  (value_header
    (identifier) @type)
]

(any_declarator
  [
    (array_declarator
      (identifier) @type)
    (simple_declarator
      (identifier) @type)
  ])

[
  (formal_parameter
    (identifier) @type.parameter)
  (formal_parameter_names
    (identifier) @type.parameter)
]

; Modules

[
  (module_dcl
    (identifier) @namespace)
  (template_module_dcl
    (identifier) @namespace)
  (template_module_inst
    (identifier) @namespace)
  (template_module_inst
    (scoped_name
      (identifier) @namespace))
  (template_module_ref
    (identifier) @namespace)
  (type_prefix_dcl
    (scoped_name
      (identifier) @namespace))
  (template_module_ref
    (scoped_name
      (identifier) @namespace))
]

; Members and parameters

(declarator
  [
    (array_declarator
      (identifier) @variable.other.member)
    (simple_declarator
      (identifier) @variable.other.member)
  ])

[
  (annotation_member
    (simple_declarator
      (identifier) @variable.other.member))
  (attr_declarator
    (simple_declarator
      (identifier) @variable.other.member))
  (bitfield
    (identifier) @variable.other.member)
  (consumes_dcl
    (identifier) @variable.other.member)
  (emits_dcl
    (identifier) @variable.other.member)
  (port_dcl
    (identifier) @variable.other.member)
  (provides_dcl
    (identifier) @variable.other.member)
  (publishes_dcl
    (identifier) @variable.other.member)
  (readonly_attr_declarator
    (simple_declarator
      (identifier) @variable.other.member))
  (uses_dcl
    (identifier) @variable.other.member)
]

[
  (factory_param_dcl
    (simple_declarator
      (identifier) @variable.parameter))
  (in_param_dcl
    (simple_declarator
      (identifier) @variable.parameter))
  (init_param_dcl
    (simple_declarator
      (identifier) @variable.parameter))
  (param_dcl
    (simple_declarator
      (identifier) @variable.parameter))
]

; Constants

(const_dcl
  (identifier) @constant)

(primary_expr
  (scoped_name
    (identifier) @constant))

(bit_value
  (identifier) @type.enum.variant)

(enumerator
  (identifier) @type.enum.variant)

; Operations

[
  (factory_dcl
    (identifier) @function.method)
  (finder_dcl
    (identifier) @function.method)
  (init_dcl
    (identifier) @function.method)
  (op_dcl
    (identifier) @function.method)
  (op_oneway_dcl
    (identifier) @function.method)
]

; Annotations

[
  "//@"
  "@"
  (anno_name)
  (annotation_appl_choice)
  (annotation_appl_dds_service)
  (annotation_appl_empty)
] @attribute

(annotation_appl_custom_body
  (scoped_name
    (identifier) @attribute))

(annotation_appl_data_representation
  "allowed_kinds" @variable.parameter)

[
  (annotation_appl_param
    (identifier) @variable.parameter)
  (arg_key) @variable.parameter
  (range_kind) @variable.parameter
]

[
  (autoid_kind)
  (data_representation_mask)
  (extensibility_kind)
  (placement_kind)
  (service_platform)
  (topic_platform)
  (try_construct_fail_action)
  (verbatim_language)
] @constant.builtin

; Literals

[
  (string_literal)
  (wide_string_literal)
] @string

[
  (char_literal)
  (wide_character_literal)
] @constant.character

(escape_sequence) @constant.character.escape

(integer_literal) @constant.numeric.integer

[
  (fixed_pt_literal)
  (floating_pt_literal)
] @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

; Keywords

[
  "alias"
  "consumes"
  "context"
  "default"
  "emits"
  "manages"
  "mirrorport"
  "port"
  "primarykey"
  "provides"
  "publishes"
  "supports"
  "typeid"
  "typeprefix"
  "uses"
] @keyword

[
  "@annotation"
  "attribute"
  "bitfield"
  "bitmask"
  "bitset"
  "component"
  "connector"
  "const"
  "enum"
  "eventtype"
  "exception"
  "home"
  "interface"
  "module"
  "native"
  "porttype"
  "struct"
  "typedef"
  "typename"
  "union"
  "valuetype"
] @keyword.storage.type

[
  "abstract"
  "custom"
  "in"
  "inout"
  "local"
  "multiple"
  "oneway"
  "out"
  "private"
  "public"
  "readonly"
  "truncatable"
] @keyword.storage.modifier

[
  "factory"
  "finder"
] @keyword.function

[
  "case"
  "switch"
] @keyword.control.conditional

(case_label
  "default" @keyword.control.conditional)

[
  "getraises"
  "raises"
  "setraises"
] @keyword.control.exception

[
  "import"
  (keyword_include)
] @keyword.control.import

; Preprocessor

[
  "#define"
  (preproc_directive)
] @keyword.directive

(preproc_include
  path: [
    (string_literal)
    (system_lib_string)
  ] @string.special.path)

(preproc_call
  argument: (preproc_arg) @constant)

(preproc_define
  name: (identifier) @constant)

(preproc_define
  name: (identifier) @function.macro
  .
  (macro_parameters))

(macro_parameters
  (identifier) @variable.parameter)

(macro_call
  name: (identifier) @function.macro)

; Signs

[
  "%"
  "&"
  "*"
  "+"
  "-"
  "/"
  "<<"
  "="
  ">>"
  "^"
  "|"
  "~"
] @operator

[
  ","
  "::"
  ":"
  ";"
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

; Comments

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

; Its last sign is a node of its own
(comment
  "/" @comment.block)

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[/!]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*[*!][^*/]"))

((comment
  "/" @comment.block.documentation) @_comment
  (#match? @_comment "^/\\*[*!][^*/]"))
