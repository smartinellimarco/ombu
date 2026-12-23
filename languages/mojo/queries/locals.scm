; inherits: python
; From Helix (MPL-2.0).

(parameters
  (typed_parameter
    (identifier) @local.definition.variable.parameter))

(receiver
  (identifier) @local.definition.variable.parameter)

((parameters
  (typed_parameter
    (identifier) @local.definition.variable.builtin))
  (#eq? @local.definition.variable.builtin "self"))

((receiver
  (identifier) @local.definition.variable.builtin)
  (#eq? @local.definition.variable.builtin "self"))

(comptime_parameters
  (typed_parameter
    (identifier) @local.definition.type.parameter))

(comptime_parameters
  (typed_default_parameter
    name: (identifier) @local.definition.type.parameter))
