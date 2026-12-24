; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (architecture_definition)
  (association_list)
  (block_configuration)
  (block_statement)
  (case_generate_alternative)
  (case_generate_statement)
  (case_statement)
  (component_configuration)
  (component_declaration)
  (component_instantiation_statement)
  (concurrent_conditional_signal_assignment)
  (concurrent_selected_signal_assignment)
  (concurrent_simple_signal_assignment)
  (conditional_signal_assignment)
  (configuration_declaration)
  (context_declaration)
  (entity_declaration)
  (enumeration_type_definition)
  (for_generate_statement)
  (generic_clause)
  (if_generate_statement)
  (if_statement_block)
  (loop_statement)
  (mode_view_declaration)
  (package_declaration)
  (package_definition)
  (parameter_list_specification)
  (parenthesis_expression)
  (parenthesis_group)
  (physical_type_definition)
  (port_clause)
  (process_statement)
  (protected_type_body)
  (protected_type_declaration)
  (record_type_definition)
  (sequential_block_statement)
  (simple_variable_assignment)
  (simple_waveform_assignment)
  (subprogram_definition)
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
