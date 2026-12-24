; From Helix (MPL-2.0).

[
  (anon_fn)
  (arglist)
  (attribute)
  (call_stmt)
  (do_stmt)
  (exp_wrap)
  (fn_stmt)
  (for_in_stmt)
  (for_range_stmt)
  (if_stmt)
  (local_fn_stmt)
  (local_var_stmt)
  (paramlist)
  (paramtypelist)
  (repeat_stmt)
  (ret_stmt)
  (table)
  (tbtype)
  (type_fn_stmt)
  (type_stmt)
  (typepack)
  (var_stmt)
  (while_stmt)
] @indent

[
  ")"
  "]"
  "else"
  "elseif"
  "end"
  "until"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "do"
    "for"
    "function"
    "if"
    "repeat"
    "while"
  ] @opener) @indent @extend

(ERROR
  "=" @indent @extend)

[
  (comment)
  (string)
] @opaque
