; From Helix (MPL-2.0).

[
  (knot_block)
  (stitch_block)
] @local.scope

(param
  value: (identifier) @local.definition.variable.parameter)

(param
  value: (divert
    (identifier) @local.definition.variable.parameter))

(temp_def
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

(call
  name: (identifier) @_)
