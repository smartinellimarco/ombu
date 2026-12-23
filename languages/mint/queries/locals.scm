[
  (block)
  (case_branch)
  (component_definition)
  (for_expression)
  (function_definition)
  (inline_function)
  (route)
  (style_definition)
] @local.scope

(argument
  name: (identifier) @local.definition.variable.parameter)

(let_expression
  pattern: (identifier) @local.definition.variable)

(identifier) @local.reference
