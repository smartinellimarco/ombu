; The body of a form goes one level in
[
  (external_definition)
  (function_definition)
  (lambda_stmt)
  (let_stmt)
  (macro_definition)
  (special_stmt)
  (use_module)
  (val_definition)
] @indent

; (head
;  argument
((_
  .
  (_) @anchor) @align
  (#kind-eq? @align "apply_stmt" "quasi_list")
  (#not-kind-eq? @anchor "comment"))

; (
;  head
((_
  "(" @anchor
  .
  (_) @_first) @align
  (#kind-eq? @align "apply_stmt" "quasi_list")
  (#not-same-line? @anchor @_first)
  (#offset! @anchor 0 1 0 1))

; (head argument
;       argument
((apply_stmt
  .
  (symbol) @_head
  .
  (_) @anchor) @align
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

[
  (let_bindings
    "("
    .
    "(" @anchor)
  (parameters
    .
    (decons_stmt) @anchor)
  (signature
    "("
    .
    "(" @anchor)
] @align

; What goes below a comment after what opens
((_
  "(" @anchor
  .
  (comment)) @align
  (#offset! @anchor 0 1 0 1))

; What is left open
((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment"))

((ERROR
  "(" @opener
  .
  (symbol) @_head
  .
  (_) @anchor) @align @extend
  (#not-kind-eq? @anchor "comment")
  (#same-line? @_head @anchor))

(ERROR
  "(" @opener
  .
  "(" @anchor) @align @extend

; The body of a form goes one level in
(ERROR
  "(" @opener
  .
  [
    "def"
    "let"
  ]) @indent @extend

(string) @opaque
