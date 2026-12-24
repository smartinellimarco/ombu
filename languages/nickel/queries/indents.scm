; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(atom
  "[" @anchor) @indent

(atom
  "(" @anchor) @indent

[
  (match_expr)
  (record_pattern)
  (uni_record)
] @indent

(let_binding
  "=" @anchor
  t1: (_) @indent)

(field_def
  "=" @anchor
  t: (_) @indent)

(fun_expr
  "=>" @anchor
  t: (_) @indent)

(match_branch
  "=>" @anchor
  body: (_) @indent)

(ite_expr
  "then" @anchor
  t1: (_) @indent)

(ite_expr
  "else" @anchor
  t2: (_) @indent)

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  "let" @opener) @indent @extend

(ERROR
  [
    "&&"
    "="
    "=>"
    "else"
    "then"
    "|>"
    "||"
  ] @indent @extend)

(str_chunks_multi) @opaque
