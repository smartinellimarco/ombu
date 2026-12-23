[
  (let_exp)
  (list_exp)
  (local_dec)
  (paren_exp)
  (record_exp)
  (record_ty)
  (sequence_exp)
  (sig_sigexp)
  (struct_strexp)
  (tuple_exp)
] @indent

(fmrule
  "=" @anchor
  .
  body: (_) @indent)

(valbind
  "=" @anchor
  .
  (_) @indent)

(mrule
  "=>" @anchor
  .
  (_) @indent)

(cond_exp
  [
    "then"
    "else"
  ] @anchor
  .
  (_) @indent)

(case_exp
  "of" @anchor
  (mrule) @indent)

[
  ")"
  "]"
  "end"
  "in"
  "}"
] @outdent
