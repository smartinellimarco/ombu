; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array_literal)
  (block)
  (call_expression)
  (enum_type)
  (struct_literal)
  (struct_type)
  (tagged_union_type)
  (tuple_literal)
  (tuple_type)
  (union_type)
] @indent

[
  ")"
  "]"
] @outdent

(raw_string) @opaque

(function_declaration
  "(" @anchor) @indent

; The cases of a switch are at its level
(case) @indent @extend

((_
  "}" @outdent) @_block
  (#not-kind-eq? @_block "match_expression" "switch_expression"))

((_
  "=" @_sign
  .
  (comment)*
  .
  (_) @_value) @indent
  (#kind-eq? @indent "const_declaration" "global_binding" "let_declaration")
  (#not-same-line? @_sign @_value))

; What is left open
(ERROR
  "switch"
  .
  (_)
  .
  "{" @opener) @indent.none

(ERROR
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "="
    "=>"
    "||"
  ] @indent @extend)
