; From nvim-treesitter (Apache-2.0).

[
  (assignment_expr)
  (bitstruct_body)
  (call_arg_list)
  (compound_stmt)
  (ct_for_stmt)
  (ct_foreach_stmt)
  (ct_if_stmt)
  (ct_switch_stmt)
  (declaration)
  (enum_body)
  (enum_param_list)
  (func_param_list)
  (initializer_list)
  (interface_body)
  (macro_param_list)
  (paren_cond)
  (paren_expr)
  (struct_body)
  (switch_body)
] @indent

[
  "$else"
  "$endfor"
  "$endforeach"
  "$endif"
  "$endswitch"
  ")"
  "]"
  "}"
] @outdent

; A body without braces
([
  (for_stmt
    "for" @anchor
    body: (_) @indent)
  (foreach_stmt
    "foreach" @anchor
    body: (_) @indent)
  (if_stmt
    "if" @anchor
    body: (_) @indent)
  (while_stmt
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "compound_stmt"))

[
  (block_comment)
  (bytes_literal)
  (doc_comment)
  (raw_string_literal)
] @opaque

[
  (case_stmt)
  (ct_case_stmt)
  (default_stmt)
] @indent

[
  (case_stmt)
  (default_stmt)
] @extend

(case_stmt
  [
    (break_stmt)
    (continue_stmt)
    (nextcase_stmt)
    (return_stmt)
  ] @extend.prevent-once)

(default_stmt
  [
    (break_stmt)
    (continue_stmt)
    (nextcase_stmt)
    (return_stmt)
  ] @extend.prevent-once)

; What is left open
(ERROR
  [
    "for"
    "foreach"
    "foreach_r"
    "if"
    "while"
  ] @opener
  .
  [
    (for_cond)
    (foreach_cond)
    (paren_cond)
  ] @indent @extend)

(ERROR
  [
    "="
    "do"
  ] @indent @extend)
