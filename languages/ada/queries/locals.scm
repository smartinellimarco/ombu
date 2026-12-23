; From nvim-treesitter (Apache-2.0).

[
  (block_statement)
  (compilation)
  (loop_statement)
  (package_body)
  (package_declaration)
  (subprogram_body)
  (subprogram_declaration)
  (task_body)
] @local.scope

[
  (parameter_specification
    .
    (identifier) @local.definition.variable.parameter)
  (parameter_specification
    (identifier) @local.definition.variable.parameter
    .
    ":")
]

[
  (object_declaration
    name: (identifier) @local.definition.variable)
  (loop_parameter_specification
    .
    (identifier) @local.definition.variable)
  (iterator_specification
    .
    (identifier) @local.definition.variable)
]

[
  (full_type_declaration
    .
    (identifier) @local.definition.type)
  (private_type_declaration
    .
    (identifier) @local.definition.type)
  (subtype_declaration
    .
    (identifier) @local.definition.type)
]

(object_declaration
  name: (identifier) @local.definition.constant
  .
  ":"
  .
  "constant")

(identifier) @local.reference

; Names that are of something else
[
  (aspect_association
    .
    (identifier) @_)
  (attribute_designator
    (identifier) @_)
  (component_choice_list
    (identifier) @_)
  (component_declaration
    (identifier) @_)
  (pragma_g
    (identifier) @_)
  (selected_component
    selector_name: (identifier) @_)
]
