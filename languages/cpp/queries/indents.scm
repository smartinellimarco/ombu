; inherits: c
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (condition_clause)
  (template_argument_list)
  (template_parameter_list)
] @indent

((for_range_loop
  "for" @anchor
  body: (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "compound_statement"))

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

[
  (class_specifier
    (base_class_clause) @indent)
  (function_declarator
    (trailing_return_type) @indent)
  (function_definition
    (field_initializer_list) @indent)
  (struct_specifier
    (base_class_clause) @indent)
] @anchor

; `: a(1),` over `  b(2)`, and `: a(1)` over `, b(2)`
([
  (base_class_clause
    ":" @anchor
    .
    (_) @_first)
  (field_initializer_list
    ":" @anchor
    .
    (_) @_first)
] @align
  (#same-line? @anchor @_first)
  (#offset! @anchor 0 2 0 2))

[
  (base_class_clause
    ":" @anchor
    "," @align)
  (field_initializer_list
    ":" @anchor
    "," @align)
]

((alias_declaration
  "=" @anchor
  .
  type: (_) @indent)
  (#not-same-line? @anchor @indent))

; ` public:` is a column in for some
(access_specifier) @outdent @aside

; What is left open
((alias_declaration
  "=" @indent @extend
  .
  type: (_) @_nothing)
  (#eq? @_nothing ""))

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
  "switch" @_before
  .
  (condition_clause)
  .
  "{" @opener)

(ERROR
  "namespace" @_before
  .
  "{" @opener)

(ERROR
  "namespace" @_before
  .
  (_)
  .
  "{" @opener)

(ERROR
  "extern" @_before
  .
  (string_literal)
  .
  "{" @opener)

((ERROR
  "template" @_before
  .
  "<" @opener
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))

(ERROR
  (function_declarator) @_before
  .
  ":" @indent @extend)

((ERROR
  (function_declarator) @_before
  .
  ":" @anchor
  .
  (field_initializer) @_first
  "," @align @extend .)
  (#same-line? @anchor @_first)
  (#offset! @anchor 0 2 0 2))

((ERROR
  ":" @anchor
  .
  (access_specifier) @_first
  "," @align @extend .)
  (#same-line? @anchor @_first)
  (#offset! @anchor 0 2 0 2))

(raw_string_literal) @opaque

; class A :
;     B
(ERROR
  [
    (class_specifier)
    (struct_specifier)
  ] @opener
  .
  (ERROR
    ":") @indent @extend)

(declaration_list
  [
    (class_specifier)
    (struct_specifier)
  ] @opener
  .
  (ERROR
    ":") @indent @extend)

(translation_unit
  [
    (class_specifier)
    (struct_specifier)
  ] @opener
  .
  (ERROR
    ":") @indent @extend)
