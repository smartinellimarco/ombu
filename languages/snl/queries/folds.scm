; From nvim-treesitter (Apache-2.0).

[
  (args)
  (block)
  (comment)
  (entry)
  (exit)
  (field_declaration_list)
  (init_expr)
  (preproc_elif)
  (preproc_else)
  (preproc_function_def)
  (preproc_if)
  (preproc_ifdef)
  (state)
  (state_set)
] @fold

(comment)+ @fold

(initial_defn
  (preproc_include))+ @fold

(initial_defn
  (option))+ @fold
