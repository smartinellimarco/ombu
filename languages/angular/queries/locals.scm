[
  (arrow_function)
  (document)
  (element)
  (for_statement)
  (if_statement)
  (else_if_statement)
  (statement_block)
] @local.scope

; The ones beside the element see it too
((template_reference
  name: (identifier) @local.definition.variable)
  (#set! local.scope "parent"))

(template_variable
  name: (identifier) @local.definition.variable)

(structural_let
  name: (identifier) @local.definition.variable)

(structural_directive
  alias: (identifier) @local.definition.variable)

(structural_key
  alias: (identifier) @local.definition.variable)

(structural_alias
  alias: (identifier) @local.definition.variable)

(if_condition
  alias: (identifier) @local.definition.variable)

(for_declaration
  name: (identifier) @local.definition.variable)

(for_variable
  name: (identifier) @local.definition.variable)

(let_statement
  name: (identifier) @local.definition.variable)

(arrow_function
  parameters: (identifier) @local.definition.variable.parameter)

(arrow_function_parameters
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(binding_name
  (identifier) @_)

(class_binding
  (identifier) @_)

(structural_directive
  name: (identifier) @_)

(structural_key
  name: (identifier) @_)

(member_expression
  property: (identifier) @_)

(pair
  key: (identifier) @_)

(call_expression
  function: (identifier) @_)

(pipe_call
  name: (identifier) @_)
