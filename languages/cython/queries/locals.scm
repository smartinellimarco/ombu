; inherits: python
; From Helix (MPL-2.0).

(c_function_definition) @local.scope

(c_parameters
  (maybe_typed_name
    name: (identifier) @local.definition.variable.parameter))

((c_parameters
  (maybe_typed_name
    name: (identifier) @local.definition.variable.builtin))
  (#any-of? @local.definition.variable.builtin "cls" "self"))

[
  (c_type
    (identifier) @_)
  (maybe_typed_name
    type: (identifier) @_)
]
