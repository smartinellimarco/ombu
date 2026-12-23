[
  (block)
  (lambda_unit)
  (match_arm)
  (unit_definition)
] @local.scope

(typed_parameter
  (parameter
    (identifier) @local.definition.variable.parameter))

(generic_param
  (identifier) @local.definition.type.parameter
  .)

(identifier) @local.reference

[
  (function_call
    .
    (identifier) @_)
  (field_access
    (_)
    (identifier) @_)
  (method_call
    name: (identifier) @_)
  (braced_parameter_list
    (typed_parameter
      (parameter
        (identifier) @_)))
]
