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
[
  (apply_stmt
    .
    (_) @anchor)
  (quasi_list
    .
    (_) @anchor)
] @align

; (head argument
;       argument
((apply_stmt
  .
  (symbol) @_head
  .
  (_) @anchor) @align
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

(string) @opaque
