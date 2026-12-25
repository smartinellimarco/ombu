; From nvim-treesitter (Apache-2.0).

[
  (aggregate)
  (arg_list)
  (bind)
  (build_in_function)
  (data_block)
  (expression_list)
  (named_subquery)
  (object_list)
  (quads_not_triples)
  (regex_expression)
  (select_clause)
  (string_replace_expression)
  (substring_expression)
  (triples_same_subject)
  (unfold)
] @indent

(construct_query
  "{") @indent

(string) @opaque

; What is left open
(property_list
  ";" @extend .)

((triples_same_subject
  .
  (_) @_subject
  .
  (property_list
    ";" @extend .) @indent)
  (#same-line? @_subject @indent))
