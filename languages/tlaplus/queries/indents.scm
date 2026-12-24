[
  (assumption)
  (constant_declaration)
  (finite_set_literal)
  (function_definition)
  (function_literal)
  (module_definition)
  (operator_definition)
  (parentheses)
  (pcal_definitions)
  (pcal_either)
  (pcal_if)
  (pcal_proc_var_decls)
  (pcal_var_decls)
  (pcal_while)
  (pcal_with)
  (proof_step)
  (qed_step)
  (record_literal)
  (set_filter)
  (set_map)
  (set_of_functions)
  (set_of_records)
  (theorem)
  (tuple_literal)
  (variable_declaration)
] @indent

(ERROR
  (def_eq) @indent @extend)

; What is defined goes on under where it starts
((operator_definition
  (def_eq) @_sign
  .
  (_) @anchor @align)
  (#same-line? @_sign @anchor))

((function_definition
  (def_eq) @_sign
  .
  (_) @anchor @align)
  (#same-line? @_sign @anchor))

; What a bracket holds goes under the first of it
((_
  .
  [
    "["
    "{"
    "("
    (langle_bracket)
  ] @_bracket
  .
  (_) @anchor) @align
  (#same-line? @_bracket @anchor))

((bound_op
  "(" @_bracket
  .
  (_) @anchor) @align
  (#same-line? @_bracket @anchor))

((except
  "EXCEPT" @_except
  .
  (except_update) @anchor) @align
  (#same-line? @_except @anchor))

((_
  [
    "VARIABLE"
    "VARIABLES"
    "CONSTANT"
    "CONSTANTS"
    "EXTENDS"
  ] @_keyword
  .
  (_) @anchor) @align
  (#same-line? @_keyword @anchor))

(assume_prove) @align @anchor

; What a sign gives goes one level into its line when it isn't on it
((_
  [
    (all_map_to)
    (case_arrow)
    (gets)
  ] @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

((bound_op
  "(" @_bracket
  .
  (_) @_first) @align @anchor @indent.always
  (#not-same-line? @_bracket @_first))

(use_body
  .
  (_) @anchor) @align @extend

(use_body_def
  .
  _
  .
  (_) @anchor) @align @extend

; IF and CASE can start anywhere in a line, and what is of them is one level into them
[
  (if_then_else)
  (case)
] @align @anchor @indent.always

(let_in) @align @anchor @indent.always

[
  "IN"
  "PROVE"
] @outdent

[
  (assumptions)
  (let_definitions)
] @align @anchor @extend

; \E x \in S :
;    x
(bounded_quantification
  bound: (_) @anchor) @align

(unbounded_quantification
  intro: (_) @anchor) @align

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
