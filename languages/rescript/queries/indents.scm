; From nvim-treesitter (Apache-2.0).

[
  (arguments)
  (array)
  (block)
  (formal_parameters)
  (function_type_parameters)
  (jsx_element)
  (jsx_fragment)
  (jsx_self_closing_element)
  (object)
  (object_type)
  (parenthesized_expression)
  (record)
  (record_pattern)
  (record_type)
  (tuple)
  (type_arguments)
] @indent

; a(b
;   ->c
;   ->d())
([
  (call_expression)
  (member_expression)
  (pipe_expression)
  (subscript_expression)
] @indent
  (#breaks-in? @indent "member_expression" "pipe_expression")
  (#not-first-on-line? @indent))

[
  ")"
  "]"
  "}"
  (jsx_closing_element)
] @outdent

[
  (block_comment)
  (template_string)
] @opaque

(let_binding) @indent

((function
  "=>" @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "block" "parenthesized_expression" "record"))

; switch a {
; | B => c
; }
[
  (switch_expression)
  (try_expression)
] @indent

(switch_match
  "|" @outdent)

((ternary_expression) @indent)

(jsx_self_closing_element
  "/" @outdent)

(jsx_opening_element
  ">" @outdent)

; What is left open
(ERROR
  [
    "->"
    ":"
    "="
    "=>"
    "?"
    "|"
  ] @indent @extend)

(ERROR
  "switch" @opener) @indent @extend

(ERROR
  (jsx_opening_element) @opener) @indent @extend
