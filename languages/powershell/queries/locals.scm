[
  (command
    (block))
  (function_definition)
  (method_definition)
  (parenthesized_expression
    (block))
] @local.scope

(argument_list
  (block) @local.scope)

(hash_entry
  value: (block) @local.scope)

(assignment
  right: (block) @local.scope)

(parameter
  name: (_) @local.definition.variable.parameter)

(assignment
  left: (variable) @local.definition.variable)

(assignment
  left: (cast_expression
    value: (variable) @local.definition.variable))

(assignment
  left: (array_literal
    (variable) @local.definition.variable))

(foreach_statement
  variable: (variable) @local.definition.variable)

(variable) @local.reference
