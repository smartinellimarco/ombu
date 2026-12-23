[
  (function_clause)
  (let_expression)
  (local_declaration)
  (match)
] @local.scope

((function_clause
  parameter: [
    (identifier) @local.definition.variable.parameter
    (tuple_pattern
      [
        (annotated_pattern
          .
          (identifier) @local.definition.variable.parameter)
        (identifier) @local.definition.variable.parameter
      ])
  ])
  (#not-match? @local.definition.variable.parameter "^[A-Z]"))

((match
  pattern: (identifier) @local.definition.variable.parameter)
  (#not-match? @local.definition.variable.parameter "^[A-Z]"))

(identifier) @local.reference
