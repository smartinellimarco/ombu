; From Helix (MPL-2.0).

; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; From nvim-treesitter (Apache-2.0).

[
  (const_section)
  (var_section)
  (let_section)
  (type_section)
  (using_section)
  (object_declaration)
  (tuple_type)
  (enum_declaration)
  (case)
  (if)
  (when)
  (conditional_declaration)
  (variant_declaration)
  (of_branch)
  (elif_branch)
  (else_branch)
  (for)
  (while)
  (block)
  (static_statement)
  (pragma_statement)
  (try)
  (except_branch)
  (finally_branch)
  (do_block)
  (call
    (argument_list
      (statement_list)))
  (proc_declaration)
  (func_declaration)
  (method_declaration)
  (iterator_declaration)
  (converter_declaration)
  (template_declaration)
  (macro_declaration)
  (proc_expression)
  (func_expression)
  (iterator_expression)
  (concept_declaration)
] @fold

[
  (export_statement)
  (import_from_statement)
  (import_statement)
]+ @fold

(documentation_comment)+ @fold

[
  (block_comment)
  (block_documentation_comment)
] @fold
