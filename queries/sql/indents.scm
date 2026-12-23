; From nvim-treesitter (Apache-2.0).

[
  (block)
  (case)
  (column_definitions)
  (cte)
  (enum_elements)
  (function_arguments)
  (insert)
  (list)
  (select)
  (subquery)
  (when_clause)
] @indent

[
  ")"
  "]"
  (keyword_end)
] @outdent

(insert
  (keyword_values) @outdent)

(marginalia) @opaque
