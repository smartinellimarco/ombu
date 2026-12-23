; From nvim-treesitter (Apache-2.0).

[
  (class_method_definition)
  (function_statement)
  (script_block_expression)
] @local.scope

(script_parameter
  (variable) @local.definition.variable.parameter)

(class_method_parameter
  (variable) @local.definition.variable.parameter)

(assignment_expression
  (left_assignment_expression
    (logical_expression
      (bitwise_expression
        (comparison_expression
          (additive_expression
            (multiplicative_expression
              (format_expression
                (range_expression
                  (array_literal_expression
                    (unary_expression
                      (variable) @local.definition.variable)))))))))))

(foreach_statement
  (variable) @local.definition.variable)

(variable) @local.reference
