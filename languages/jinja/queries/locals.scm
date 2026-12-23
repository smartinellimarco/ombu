[
  (block_block)
  (call_block)
  (for_block)
  (macro_block)
  (with_block)
] @local.scope

(in_expression
  (identifier) @local.definition.variable)

(with_statement
  (assignment_expression
    .
    (identifier) @local.definition.variable))

(call_statement
  (identifier) @local.definition.variable.parameter)

(macro_statement
  (function_call
    (arg
      .
      (expression
        (binary_expression
          (unary_expression
            (primary_expression
              (identifier) @local.definition.variable.parameter)))))))

(macro_statement
  (function_call
    (arg
      .
      (identifier) @local.definition.variable.parameter
      (binary_operator))))

(identifier) @local.reference

(primary_expression
  "."
  (identifier) @_)

(assignment_expression
  "."
  (identifier) @_)

(function_call
  (identifier) @_)

(arg
  .
  (identifier) @_
  (binary_operator))

(block_statement
  (identifier) @_)
