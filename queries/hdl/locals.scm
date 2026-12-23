; From Helix (MPL-2.0).

(chip_definition) @local.scope

[
  (in_section
    input_pin_name: (identifier) @local.definition.variable.parameter)
  (in_section
    input_pin_name: (bus_identifier
      (identifier) @local.definition.variable.parameter))
  (out_section
    output_pin_name: (identifier) @local.definition.variable.parameter)
  (out_section
    output_pin_name: (bus_identifier
      (identifier) @local.definition.variable.parameter))
]

[
  (connection
    chip_pin: (identifier) @local.reference)
  (connection
    chip_pin: (bus_identifier
      (identifier) @local.reference))
  (clocked_body
    (identifier) @local.reference)
]
