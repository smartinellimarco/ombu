; From Helix (MPL-2.0).

[
  (architecture_definition)
  (process_statement)
  (subprogram_definition)
] @local.scope

(parameter_list_specification
  (interface_list
    (_
      (identifier_list
        (identifier) @local.definition.variable.parameter))))

(signal_declaration
  (identifier_list
    (identifier) @local.definition.variable))

(variable_declaration
  (identifier_list
    (identifier) @local.definition.variable))

(constant_declaration
  (identifier_list
    (identifier) @local.definition.constant))

(enumeration_literal
  constant: (identifier) @local.definition.type.enum.variant)

(name
  .
  (identifier) @local.reference)

(association_element
  (name
    .
    (identifier) @_)
  .
  "=>")
