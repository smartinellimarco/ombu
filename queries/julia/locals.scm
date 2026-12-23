; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arrow_function_expression)
  (do_clause)
  (for_statement)
  (function_definition)
  (let_statement)
  (macro_definition)
] @local.scope

(assignment
  .
  (call_expression)) @local.scope

(signature
  (call_expression
    (argument_list
      [
        (identifier) @local.definition.variable.parameter
        (typed_expression
          .
          (identifier) @local.definition.variable.parameter)
        (assignment
          .
          (identifier) @local.definition.variable.parameter)
        (assignment
          .
          (typed_expression
            .
            (identifier) @local.definition.variable.parameter))
        (splat_expression
          (identifier) @local.definition.variable.parameter)
      ])))

(signature
  (_
    (call_expression
      (argument_list
        [
          (identifier) @local.definition.variable.parameter
          (typed_expression
            .
            (identifier) @local.definition.variable.parameter)
          (assignment
            .
            (identifier) @local.definition.variable.parameter)
          (assignment
            .
            (typed_expression
              .
              (identifier) @local.definition.variable.parameter))
          (splat_expression
            (identifier) @local.definition.variable.parameter)
        ]))))

(assignment
  .
  (call_expression
    (argument_list
      [
        (identifier) @local.definition.variable.parameter
        (typed_expression
          .
          (identifier) @local.definition.variable.parameter)
        (assignment
          .
          (identifier) @local.definition.variable.parameter)
        (assignment
          .
          (typed_expression
            .
            (identifier) @local.definition.variable.parameter))
        (splat_expression
          (identifier) @local.definition.variable.parameter)
      ])))

(arrow_function_expression
  .
  (identifier) @local.definition.variable.parameter)

(arrow_function_expression
  .
  (argument_list
    (identifier) @local.definition.variable.parameter))

(do_clause
  .
  (identifier) @local.definition.variable.parameter)

(function_definition
  (block
    (assignment
      .
      (identifier) @local.definition.variable)))

(let_statement
  (assignment
    .
    (identifier) @local.definition.variable))

(for_binding
  .
  (identifier) @local.definition.variable)

(identifier) @local.reference

(call_expression
  .
  (identifier) @_)

(field_expression
  (_)
  (identifier) @_)

(call_expression
  (argument_list
    (assignment
      .
      (identifier) @_)))
