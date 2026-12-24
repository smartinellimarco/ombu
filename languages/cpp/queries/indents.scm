; inherits: c
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (condition_clause)
  (subscript_argument_list)
  (template_argument_list)
  (template_parameter_list)
  (requirement_seq)
] @indent

(template_argument_list
  ">" @outdent)

(template_parameter_list
  ">" @outdent)

((for_range_loop
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

([
  (condition_clause
    .
    (_) @anchor)
  (template_argument_list
    .
    (_) @anchor)
  (template_parameter_list
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

(function_definition
  (field_initializer_list) @indent) @anchor

(access_specifier) @outdent

; What is left open
(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (condition_clause) @indent @extend)

(ERROR
  "for" @opener
  ":"
  ")" @indent @extend)

(ERROR
  "switch"
  .
  (condition_clause)
  .
  "{" @opener) @indent.none

(ERROR
  (function_declarator)
  .
  ":" @indent @extend)

(raw_string_literal) @opaque
