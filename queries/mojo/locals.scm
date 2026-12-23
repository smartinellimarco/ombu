; inherits: python
; From Helix (MPL-2.0).

(parameters
  (typed_parameter
    (identifier) @local.definition.variable.parameter))

((parameters
  (typed_parameter
    (identifier) @local.definition.variable.builtin))
  (#eq? @local.definition.variable.builtin "self"))

(type_parameter
  (type
    (constrained_type
      .
      (type
        (identifier) @local.definition.type.parameter))))
