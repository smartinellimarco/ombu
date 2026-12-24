; The brace can be in a line of its own, and an annotation above it
(_
  "{" @anchor) @indent

[
  (factory_dcl
    "(" @anchor)
  (finder_dcl
    "(" @anchor)
  (init_dcl
    "(" @anchor)
  (op_dcl
    "(" @anchor)
  (op_oneway_dcl
    "(" @anchor)
] @indent

[
  (annotation_appl_builtin_body)
  (annotation_appl_custom_body)
  (raises_expr)
] @indent

[
  ")"
  "}"
] @outdent

(comment) @opaque

[
  (preproc_call)
  (preproc_define)
  (preproc_include)
] @margin

(case) @indent

(case
  (case_label)
  .
  (case_label) @outdent)

; What is left open
(ERROR
  (case_label) @indent @extend)
