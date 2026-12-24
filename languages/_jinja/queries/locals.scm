[
  (arrow_function)
  (block_definition)
  (call_statement)
  (comprehension)
  (for_statement)
  (macro_definition)
] @local.scope

((body_statement) @local.scope
  name: (tag_name) @_name
  (#eq? @_name "with"))

(parameter
  name: (identifier) @local.definition.variable.parameter)

(arrow_function
  parameters: [
    (identifier) @local.definition.variable.parameter
    (parenthesized_expression
      (identifier) @local.definition.variable.parameter)
    (tuple
      (identifier) @local.definition.variable.parameter)
  ])

(for_statement
  item: (identifier) @local.definition.variable)

(for_statement
  item: (tuple
    (identifier) @local.definition.variable))

(comprehension
  item: (identifier) @local.definition.variable)

(set_statement
  variable: (identifier) @local.definition.variable)

(identifier) @local.reference
