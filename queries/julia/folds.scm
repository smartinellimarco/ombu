; From Helix (MPL-2.0).

[
  (block_comment)
  (compound_statement)
  (do_clause)
  (for_statement)
  (function_definition)
  (if_statement)
  (let_statement)
  (macro_definition)
  (module_definition)
  (quote_statement)
  (string_literal)
  (struct_definition)
  (try_statement)
  (while_statement)
] @fold

(line_comment)+ @fold

([
  (import_statement)
  (using_statement)
])+ @fold
