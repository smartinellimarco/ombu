; From nvim-treesitter (Apache-2.0).

[
  (exception_declaration)
  (external_declaration)
  (function_type_parameters)
  (jsx_element)
  (jsx_fragment)
  (jsx_opening_element)
  (jsx_self_closing_element)
  (module_binding)
  (type_binding)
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
  (#not-first-on-line? @indent)
  (#not-held-by? @indent "await_expression"))

((await_expression) @indent
  (#not-first-on-line? @indent))

[
  ")"
  (jsx_closing_element)
] @outdent

[
  (block_comment)
  (template_string)
] @opaque

(let_binding) @indent

((function
  "=>" @opener
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block" "parenthesized_expression" "record"))

; switch a {
; | B => c
; }
[
  (switch_expression)
  (try_expression)
] @indent

(switch_match
  "|" @outdent)

(try_expression
  "}" @outdent)

; | {
;     a,
;   } => {
;     b,
;   }
(switch_match
  pattern: (_) @indent.always
  (#not-kind-eq? @indent.always "or_pattern"))

((switch_match
  "|" @_bar
  body: (sequence_expression
    .
    (expression_statement) @indent.always
    .))
  (#same-line? @_bar @indent.always))

; | A({
;     b: int,
;   })
(variant_declaration) @indent.always

; | B
; | C => d
(switch_match
  pattern: (or_pattern
    "|" @outdent))

(or_pattern
  (or_pattern
    "|" @outdent))

((ternary_expression) @indent)

(jsx_self_closing_element
  "/" @outdent)

(jsx_fragment
  "<" @outdent
  .
  "/")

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
  [
    "<"
    "switch"
    (jsx_opening_element)
  ] @opener) @indent @extend

; | A({
(ERROR
  "|" @opener
  .
  [
    (polyvar_identifier)
    (variant_identifier)
  ]?
  .
  [
    "("
    "["
    "{"
  ]) @indent.always @extend

; | {
;     a,
;   } =>
(ERROR
  "|" @_before
  .
  (_) @indent.always
  .
  "=>")

; | A => b({
((ERROR
  "|" @opener
  .
  (_)
  .
  (guard)?
  .
  "=>" @_arrow
  .
  (_)?
  .
  [
    "("
    "["
    "{"
    (jsx_opening_element)
  ]) @indent.always @extend
  (#same-line? @opener @_arrow))
