; From nvim-treesitter (Apache-2.0).

[
  (aggregate)
  (arg_list)
  (bind)
  (build_in_function)
  (data_block)
  (expression_list)
  (group_clause)
  (named_subquery)
  (object_list)
  (order_clause)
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

; Each thing asked on a line of its own
((select_clause) @extend
  (#not-one-line? @extend))

; What is left open
(ERROR
  [
    "DISTINCT"
    "SELECT"
  ] @indent @extend .)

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
