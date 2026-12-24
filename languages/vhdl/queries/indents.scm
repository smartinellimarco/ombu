; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (alias_declaration)
  (architecture_definition)
  (assertion_statement)
  (association_element)
  (association_list)
  (attribute_declaration)
  (attribute_specification)
  (block_configuration)
  (block_statement)
  (case_generate_alternative)
  (case_generate_statement)
  (case_statement)
  (component_configuration)
  (component_declaration)
  (component_instantiation_statement)
  (concurrent_assertion_statement)
  (concurrent_conditional_signal_assignment)
  (concurrent_procedure_call_statement)
  (concurrent_selected_signal_assignment)
  (concurrent_simple_signal_assignment)
  (conditional_signal_assignment)
  (configuration_declaration)
  (configuration_specification)
  (constant_declaration)
  (context_declaration)
  (context_reference)
  (disconnection_specification)
  (element_association)
  (entity_declaration)
  (enumeration_type_definition)
  (exit_statement)
  (file_declaration)
  (for_generate_statement)
  (generic_clause)
  (group_declaration)
  (group_template_declaration)
  (if_generate_statement)
  (if_statement_block)
  (interface_declaration)
  (library_clause)
  (loop_statement)
  (mode_view_declaration)
  (next_statement)
  (package_declaration)
  (package_definition)
  (package_instantiation_declaration)
  (parameter_list_specification)
  (parenthesis_expression)
  (parenthesis_group)
  (physical_type_definition)
  (port_clause)
  (private_variable_declaration)
  (procedure_call_statement)
  (process_statement)
  (protected_type_body)
  (protected_type_declaration)
  (record_type_definition)
  (report_statement)
  (return_statement)
  (selected_force_assignment)
  (selected_variable_assignment)
  (selected_waveform_assignment)
  (sequential_block_statement)
  (signal_declaration)
  (simple_force_assignment)
  (simple_release_assignment)
  (simple_variable_assignment)
  (simple_waveform_assignment)
  (subprogram_declaration)
  (subprogram_definition)
  (subprogram_instantiation_declaration)
  (subtype_declaration)
  (type_declaration)
  (use_clause)
  (variable_declaration)
  (wait_statement)
] @indent

[
  ")"
  "begin"
  "elsif"
  (end_architecture)
  (end_block)
  (end_case)
  (end_component)
  (end_configuration)
  (end_context)
  (end_entity)
  (end_for)
  (end_generate)
  (end_if)
  (end_loop)
  (end_package)
  (end_package_body)
  (end_process)
  (end_record)
  (end_units)
  (end_view)
  (protected_type_body_end)
  (protected_type_declaration_end)
  (subprogram_end)
] @outdent

(subprogram_head
  "is" @outdent)

(block_comment) @opaque

(case_statement_alternative) @indent @extend

(else_statement
  "else" @outdent)

(else_generate
  "else" @outdent)

; What is left open
(ERROR
  [
    "architecture"
    "component"
    "entity"
    "package"
    "process"
    "record"
    (case_expression)
    (for_loop)
    (if_statement)
  ] @opener) @indent @extend

(ERROR
  "else" @indent @extend)

(ERROR
  (assertion) @indent @extend .)
