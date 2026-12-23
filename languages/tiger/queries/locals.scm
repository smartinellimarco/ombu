; From nvim-treesitter (Apache-2.0).

[
  (class_declaration)
  (class_type)
  (for_expression)
  (function_declaration)
  (let_expression)
  (method_declaration)
  (primitive_declaration)
] @local.scope

(function_declaration
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

(primitive_declaration
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

(parameters
  name: (identifier) @local.definition.variable.parameter)

(variable_declaration
  name: (identifier) @local.definition.variable)

(for_expression
  index: (identifier) @local.definition.variable)

(identifier) @local.reference

; Methods are found in their class, and types have names of their own
[
  (class_declaration
    name: (identifier) @_)
  (field_declaration
    name: (identifier) @_)
  (method_call
    method: (identifier) @_)
  (method_declaration
    name: (identifier) @_)
  (type_declaration
    name: (identifier) @_)
]
