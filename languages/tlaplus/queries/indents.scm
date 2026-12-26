[
  (assumption)
  (constant_declaration)
  (function_definition)
  (module_definition)
  (operator_definition)
  (pcal_definitions)
  (pcal_either)
  (pcal_if)
  (pcal_proc_var_decls)
  (pcal_var_decls)
  (pcal_while)
  (pcal_with)
  (proof_step)
  (qed_step)
  (tuple_literal)
  (variable_declaration)
] @indent

(ERROR
  [
    "|->"
    (all_map_to)
    (def_eq)
  ] @indent @extend)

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

; A proof goes where its theorem is
((theorem
  [
    "COROLLARY"
    "LEMMA"
    "PROPOSITION"
    "THEOREM"
    (def_eq)
  ] @anchor
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

; What a sign gives goes one level into its line when it isn't on it
((_
  [
    (all_map_to)
    (case_arrow)
    (gets)
  ] @anchor
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

((bound_op
  "(" @_bracket
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_first) @align @anchor @indent.always
  (#not-same-line? @_bracket @_first))

(use_body
  .
  (_) @anchor) @align

(use_body_def
  .
  _
  .
  (_) @anchor) @align

; A step whose proof isn't written yet
([
  (case_proof_step
    (_) @_last .)
  (pick_proof_step
    (_) @_last .)
  (suffices_proof_step
    (_) @_last .)
] @extend
  (#not-kind-eq? @_last "non_terminal_proof" "terminal_proof"))

; IF and CASE can start anywhere in a line, and what is of them is one level into them
[
  (if_then_else)
  (case)
] @align @anchor @indent.always

; IF a THEN b
;      ELSE c
((if_then_else
  "THEN" @anchor
  .
  (_) @_then
  "ELSE" @align)
  (#same-line? @anchor @_then))

; IF a
;   THEN
;     b
;   ELSE
;     c
((if_then_else
  "IF" @_if
  "THEN" @anchor
  "ELSE" @align)
  (#not-same-line? @_if @anchor))

((if_then_else
  "IF" @_if
  [
    "ELSE"
    "THEN"
  ] @anchor
  .
  (_) @align @indent.always)
  (#not-same-line? @_if @anchor)
  (#not-same-line? @anchor @align))

; IF a THEN
;   b
; ELSE
((if_then_else
  "IF" @anchor
  "THEN" @_then
  .
  (_) @_first
  "ELSE" @align)
  (#same-line? @anchor @_then)
  (#not-same-line? @_then @_first))

; IF a THEN b
; ELSE IF c THEN d
; ELSE e
((if_then_else
  "IF" @anchor
  "THEN" @_then
  "ELSE" @align
  .
  (if_then_else) @_else)
  (#same-line? @anchor @_then)
  (#same-line? @align @_else))

((if_then_else
  "ELSE" @anchor
  .
  (if_then_else
    "IF" @_if
    "THEN" @_then
    "ELSE" @align))
  (#same-line? @anchor @_if)
  (#same-line? @_if @_then))

; What THEN gives has the ELSE below it
((if_then_else
  "THEN" @anchor
  .
  (_) @align @extend)
  (#same-line? @anchor @align))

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

; One that starts with a comment has the rest under it
((conj_item
  (bullet_conj) @anchor
  .
  [
    (block_comment)
    (comment)
  ]) @align
  (#offset! @anchor 0 3 0 3))

((disj_item
  (bullet_disj) @anchor
  .
  [
    (block_comment)
    (comment)
  ]) @align
  (#offset! @anchor 0 3 0 3))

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

; What is left open
(ERROR
  [
    "CONSTANT"
    "CONSTANTS"
    "EXTENDS"
    "VARIABLE"
    "VARIABLES"
  ] @opener
  .
  (_) @anchor
  "," .) @align @extend

((ERROR
  [
    "("
    "["
    "{"
    (langle_bracket)
  ] @opener
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))

(ERROR
  [
    "DEF"
    "EXCEPT"
  ] @opener
  .
  (_) @anchor) @align @extend

((ERROR
  "ASSUME" @opener
  .
  (_) @anchor) @align @extend
  (#match? @align ",\\s*$"))

(ERROR
  [
    (exists)
    (forall)
  ] @opener
  .
  (quantifier_bound) @anchor) @align @extend

(ERROR
  [
    "CASE"
    "IF"
    "LET"
  ] @opener @anchor) @align @indent.always @extend

(ERROR
  "IF" @opener
  "THEN" @anchor
  .
  (_)) @align @extend

((ERROR
  "IF" @_if
  "ELSE" @opener @anchor .) @align @indent.always @extend
  (#not-same-line? @_if @anchor))

((ERROR
  "IF" @opener @anchor
  "ELSE" @_else .) @align @indent.always @extend
  (#same-line? @anchor @_else))

(ERROR
  "BY" @opener
  .
  (_) @anchor
  "," .) @align @extend

[
  (_
    (identifier_ref) @_name
    .
    (ERROR
      "(" @opener @anchor) @align @indent.always @extend)
  (ERROR
    (identifier_ref) @_name
    .
    (ERROR
      "(" @opener @anchor) @align @indent.always @extend)
]

(ERROR
  [
    (proof_step_id)
    "begin"
    "either"
    "if"
    "variables"
    "while"
    "with"
  ] @opener) @indent @extend

(qed_step
  "QED" @extend .)

[
  (_
    (_
      (identifier_ref) @_name .)
    .
    (ERROR
      "(" @opener @anchor) @align @indent.always @extend)
  (ERROR
    (_
      (identifier_ref) @_name .)
    .
    (ERROR
      "(" @opener @anchor) @align @indent.always @extend)
]

; VARIABLES
;   a
(ERROR
  [
    "ASSUME"
    "ASSUMPTION"
    "AXIOM"
    "BY"
    "CONSTANT"
    "CONSTANTS"
    "COROLLARY"
    "EXTENDS"
    "LEMMA"
    "PROPOSITION"
    "THEOREM"
    "VARIABLE"
    "VARIABLES"
  ] @indent @extend .)

; ASSUME a
; PROVE  b
((ERROR
  [
    "SUFFICES"
    (def_eq)
    (proof_step_id)
  ] @_before
  .
  "ASSUME" @opener @anchor) @align @extend
  (#not-match? @align ",\\s*$"))
