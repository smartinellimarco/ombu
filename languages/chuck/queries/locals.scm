[
  (block)
  (class_body)
  (for_each_statement)
  (for_statement)
  (function_definition)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

((declarator
  name: (identifier) @local.definition.variable)
  (#not-match? @local.definition.variable "^[A-Z]"))

(identifier) @local.reference

[
  (call_expression
    function: (identifier) @_)
  (duration
    unit: (identifier) @_)
  (member_expression
    property: (identifier) @_)
  (type
    (identifier) @_)
]
