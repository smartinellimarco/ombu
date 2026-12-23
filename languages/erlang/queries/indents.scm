[
  (anonymous_fun)
  (binary)
  (block_expr)
  (case_expr)
  (catch_clause)
  (cr_clause)
  (expr_args)
  (fun_clause)
  (function_clause)
  (if_clause)
  (if_expr)
  (list)
  (map_expr)
  (maybe_expr)
  (paren_expr)
  (receive_after)
  (receive_expr)
  (record_decl)
  (record_expr)
  (try_expr)
  (tuple)
] @indent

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

((match_expr
  "=" @_sign
  .
  rhs: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

(ERROR
  [
    "->"
    "of"
  ] @indent @extend)
