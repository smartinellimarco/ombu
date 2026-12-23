[
  (block)
  (constraints)
  (declare_decl)
  (formal_parameters)
  (from_accumulate)
  (lhs)
  (method_call)
  (modify_block)
  (query_decl)
  (rhs)
  (rule_decl)
] @indent

[
  (lhs)
  (rhs)
] @extend

(ERROR
  [
    "then"
    "when"
  ] @indent @extend)

(ERROR
  [
    "declare"
    "query"
    "rule"
  ] @indent @extend)

[
  "end"
  ")"
  "]"
  "}"
] @outdent
