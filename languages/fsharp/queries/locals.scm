; From Helix (MPL-2.0).

[
  (for_expression)
  (fun_expression)
  (function_or_value_defn)
  (member_defn)
  (rule)
] @local.scope

(function_declaration_left
  .
  (identifier) @local.definition.function
  (#set! local.scope "parent"))

(argument_patterns
  (long_identifier
    (identifier) @local.definition.variable.parameter))

(argument_patterns
  (typed_pattern
    (identifier_pattern
      (long_identifier_or_op
        (identifier) @local.definition.variable.parameter))))

(method_or_prop_defn
  args: (identifier_pattern
    (long_identifier_or_op
      (identifier) @local.definition.variable.parameter)))

(method_or_prop_defn
  args: (paren_pattern
    (typed_pattern
      (identifier_pattern
        (long_identifier_or_op
          (identifier) @local.definition.variable.parameter)))))

(long_identifier_or_op
  (identifier) @local.reference)

(long_identifier_or_op
  (long_identifier
    .
    (identifier) @local.reference))

(dot_expression
  field: (long_identifier_or_op
    (identifier) @_))

(dot_expression
  field: (long_identifier_or_op
    (long_identifier
      .
      (identifier) @_)))
