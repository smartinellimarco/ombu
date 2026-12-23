; From Helix (MPL-2.0).

[
  (architecture_definition)
  (block_comment)
  (block_configuration)
  (block_statement)
  (case_generate_statement)
  (case_statement)
  (component_declaration)
  (component_instantiation_statement)
  (configuration_declaration)
  (context_declaration)
  (entity_declaration)
  (for_generate_statement)
  (generic_clause)
  (generic_map_aspect)
  (if_generate_statement)
  (if_statement_block)
  (loop_statement)
  (package_declaration)
  (package_definition)
  (port_clause)
  (port_map_aspect)
  (process_statement)
  (record_type_definition)
  (subprogram_definition)
] @fold

[
  (library_clause)
  (use_clause)
]+ @fold

(line_comment)+ @fold
