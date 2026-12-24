[
  (anonymous_fun)
  (binary)
  (binary_op_expr)
  (block_expr)
  (callback)
  (case_expr)
  (compile_options_attribute)
  (cr_clause)
  (export_attribute)
  (export_type_attribute)
  (expr_args)
  (fun_clause)
  (function_clause)
  (if_clause)
  (if_expr)
  (import_attribute)
  (list)
  (list_comprehension)
  (macro_call_args)
  (map_expr)
  (map_expr_update)
  (match_expr)
  (maybe_expr)
  (nominal)
  (opaque)
  (optional_callbacks_attribute)
  (paren_expr)
  (pp_define)
  (receive_expr)
  (record_decl)
  (record_expr)
  (record_update_expr)
  (spec)
  (try_expr)
  (tuple)
  (type_alias)
  (wild_attribute)
] @indent

; catch Class:Reason ->
((try_expr
  "catch" @_keyword
  (catch_clause) @indent)
  (#not-same-line? @_keyword @indent))

[
  ")"
  ">>"
  "]"
  "after"
  "catch"
  "end"
  "of"
  "}"
] @outdent

; f(X) when
;     X > 0
; ->
(function_clause
  body: (clause_body
    .
    "->" @outdent))

; What is left open
(ERROR
  [
    "begin"
    "case"
    "if"
    "receive"
    "try"
  ] @opener) @indent @extend

(ERROR
  [
    "("
    "->"
    "="
    "after"
    "fun"
    "of"
    "when"
  ] @indent @extend)

((_) @anchor
  .
  (ERROR
    .
    ","
    .) @indent @extend)

[
  (comment)
  (string)
] @opaque
