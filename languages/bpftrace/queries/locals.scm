(macro_definition) @local.scope

((macro_definition
  name: (identifier) @local.definition.function.macro)
  (#set! local.scope "parent"))

(macro_parameters
  [
    (identifier)
    (scratch_variable)
  ] @local.definition.variable.parameter)

(macro_parameters
  (map_variable
    (map_identifier) @local.definition.variable.parameter))

[
  (identifier)
  (map_identifier)
  (scratch_variable)
] @local.reference

(field_expression
  field: (identifier) @_)

(named_argument
  name: (identifier) @_)

(record
  .
  (identifier) @_)
