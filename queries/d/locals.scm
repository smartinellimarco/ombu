; From Helix (MPL-2.0).

[
  (block_statement)
  (constructor)
  (foreach_statement)
  (for_statement)
  (function_declaration)
  (function_literal)
] @local.scope

(parameter
  (type)
  .
  (identifier) @local.definition.variable.parameter)

(function_literal
  (type)
  .
  (identifier) @local.definition.variable.parameter)

(function_literal
  .
  (identifier) @local.definition.variable.parameter
  .
  "=>")

(function_literal
  (type
    .
    (identifier) @local.definition.variable.parameter
    .)
  .
  [
    ","
    ")"
  ])

(template_parameter
  .
  (identifier) @local.definition.type.parameter)

(block_statement
  (variable_declaration
    (declarator
      .
      (identifier) @local.definition.variable)))

(auto_declaration
  variable: (identifier) @local.definition.variable)

(foreach_type
  (identifier) @local.definition.variable)

(catch_statement
  (identifier) @local.definition.variable)

(identifier) @local.reference

(property_expression
  "."
  (identifier) @_)

(named_argument
  (identifier) @_
  .
  ":")

(module_fqn
  (identifier) @_)
