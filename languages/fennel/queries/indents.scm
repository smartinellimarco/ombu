; (head
;  argument
(list
  .
  (_) @anchor) @align

; (head argument
;       argument
((list
  call: [
    (symbol)
    (multi_symbol)
    (multi_symbol_method)
  ] @_head
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

((_
  call: (symbol) @_head
  .
  (_) @anchor) @align
  (#same-line? @_head @anchor)
  (#kind-eq? @align "global_form" "if_form" "local_form" "set_form" "var_form"))

; (let [...]
;   body
;
; The spaces of the pattern: a line break typed after the head is part of it until the next parse.
((accumulate_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((case_catch
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((case_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((case_guard
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((case_guard_or_special
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((case_try_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((collect_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((each_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((faccumulate_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((fcollect_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((fn_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((for_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((hashfn_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((icollect_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((lambda_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((let_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((macro_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((match_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((match_try_form
  "(" @anchor) @align
  (#offset! @anchor 0 2 0 2))

((list
  call: (symbol) @_head @anchor) @align
  (#match? @_head "^(doto|when|while|with-open|eval-compiler|macros|tail!)\\s*$")
  (#offset! @anchor 0 1 0 1))

; (do
;   a)
((list
  call: (symbol) @anchor
  .
  (_) @_first) @align
  (#match? @anchor "^do\\s*$")
  (#not-same-line? @anchor @_first)
  (#offset! @anchor 0 1 0 1))

; The rest is aligned to what comes first
([
  (for_iter_body
    .
    (_) @anchor)
  (iter_body
    .
    (_) @anchor)
] @align)

(let_vars
  .
  (_) @anchor) @align

(sequence
  .
  (_) @anchor) @align

(sequence_arguments
  .
  (_) @anchor) @align

(sequence_binding
  .
  (_) @anchor) @align

(table
  .
  (_) @anchor) @align

(table_binding
  .
  (_) @anchor) @align

(table_metadata
  .
  (_) @anchor) @align

; What goes below a comment after what opens
((_
  [
    "("
    "["
    "{"
  ] @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

[
  (docstring)
  (string)
] @opaque

; What is left open
(ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend

((ERROR
  "(" @opener
  .
  [
    (symbol)
    (multi_symbol)
    (multi_symbol_method)
  ] @_head
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(doto|when|while|with-open|eval-compiler|macros|tail!)\\s*$")
  (#offset! @anchor 0 1 0 1))

(ERROR
  [
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

((ERROR
  "(" @opener
  .
  (symbol) @_head @anchor) @align @extend
  (#match? @_head "^(accumulate|case|case-try|collect|each|faccumulate|fcollect|fn|for|icollect|lambda|let|macro|match|match-try|λ)\\s*$")
  (#offset! @anchor 0 1 0 1))

((ERROR
  "(" @opener
  .
  (symbol) @anchor .) @align @extend
  (#match? @anchor "^do\\s*$")
  (#offset! @anchor 0 1 0 1))
