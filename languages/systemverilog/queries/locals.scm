; From Helix (MPL-2.0).

[
  (class_declaration)
  (function_body_declaration)
  (generate_block)
  (interface_declaration)
  (loop_generate_construct)
  (loop_statement)
  (module_declaration)
  (par_block)
  (program_declaration)
  (seq_block)
  (task_body_declaration)
] @local.scope

[
  (ansi_port_declaration
    port_name: (_) @local.definition.variable.parameter)
  (tf_port_item
    name: (_) @local.definition.variable.parameter)
]

[
  (input_declaration
    (list_of_port_identifiers
      (simple_identifier) @local.definition.variable.parameter))
  (output_declaration
    (list_of_port_identifiers
      (simple_identifier) @local.definition.variable.parameter))
  (output_declaration
    (list_of_variable_port_identifiers
      (simple_identifier) @local.definition.variable.parameter))
  (inout_declaration
    (list_of_port_identifiers
      (simple_identifier) @local.definition.variable.parameter))
  (tf_port_declaration
    (list_of_tf_variable_identifiers
      (simple_identifier) @local.definition.variable.parameter))
]

(param_assignment
  .
  (simple_identifier) @local.definition.constant)

[
  (for_variable_declaration
    (simple_identifier) @local.definition.variable)
  (loop_variables
    (simple_identifier) @local.definition.variable)
  (net_decl_assignment
    .
    (simple_identifier) @local.definition.variable)
  (list_of_genvar_identifiers
    (simple_identifier) @local.definition.variable)
]

(data_declaration
  (list_of_variable_decl_assignments
    (variable_decl_assignment
      name: (_) @local.definition.variable)))

(simple_identifier) @local.reference

; Names that are of something else
[
  (variable_lvalue
    (implicit_class_handle)
    (hierarchical_identifier
      .
      (simple_identifier) @_))
  (hierarchical_identifier
    (_)
    "."
    (simple_identifier) @_)
  (named_port_connection
    port_name: (_) @_)
  (named_parameter_assignment
    .
    "."
    .
    (simple_identifier) @_)
  (list_of_arguments
    "."
    .
    (simple_identifier) @_)
  (method_call_body
    name: (_) @_)
  (assignment_pattern
    (simple_identifier) @_)
  (text_macro_usage
    (simple_identifier) @_)
  (class_property
    (data_declaration
      (list_of_variable_decl_assignments
        (variable_decl_assignment
          name: (_) @_))))
]
