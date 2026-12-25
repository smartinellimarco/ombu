; From nvim-treesitter (Apache-2.0).

[
  (aggregate)
  (annotation_block)
  (arg_list)
  (bind)
  (blank_node_property_list)
  (bracketted_expression)
  (build_in_function)
  (collection)
  (construct_template)
  (data_block)
  (expression_list)
  (group_graph_pattern)
  (named_subquery)
  (object_list)
  (quads)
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

[
  ")"
  "]"
  "|}"
  "}"
] @outdent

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
