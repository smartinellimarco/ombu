[
  (bound_op)
  (constant_declaration)
  (finite_set_literal)
  (function_definition)
  (function_literal)
  (if_then_else)
  (let_in)
  (operator_definition)
  (parentheses)
  (pcal_definitions)
  (pcal_either)
  (pcal_if)
  (pcal_proc_var_decls)
  (pcal_var_decls)
  (pcal_while)
  (pcal_with)
  (record_literal)
  (set_filter)
  (set_map)
  (theorem)
  (tuple_literal)
  (variable_declaration)
] @indent

(ERROR
  (def_eq) @indent @extend)

; The items of a list go one under the other
(conj_list
  .
  (conj_item
    (bullet_conj) @anchor)) @align @extend

(disj_list
  .
  (disj_item
    (bullet_disj) @anchor)) @align @extend

(pcal_algorithm_body) @indent @extend

[
  ")"
  "]"
  "}"
  (rangle_bracket)
  (pcal_end_either)
  (pcal_end_if)
  (pcal_end_while)
  (pcal_end_with)
  "else"
  "elsif"
  "end"
  "or"
] @outdent

; The algorithm counts from where its comment starts, and not from the list above it
((block_comment
  (pcal_algorithm)) @margin @align @anchor)

(block_comment_text) @opaque
