; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (array_expression)
  (array_type)
  (binary_expression)
  (bounded_type)
  (declaration_list)
  (enum_variant_list)
  (field_declaration_list)
  (field_initializer_list)
  (let_chain)
  (macro_definition)
  (match_block)
  (ordered_field_declaration_list)
  (parameters)
  (parenthesized_expression)
  (range_expression)
  (slice_pattern)
  (struct_pattern)
  (token_tree)
  (token_tree_pattern)
  (trait_bounds)
  (tuple_expression)
  (tuple_pattern)
  (tuple_struct_pattern)
  (tuple_type)
  (type_arguments)
  (type_cast_expression)
  (type_parameters)
  (unit_expression)
  (use_list)
  (where_clause)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

([
  (type_arguments
    ">" @outdent)
  (type_parameters
    ">" @outdent)
])

[
  (block_comment)
  (raw_string_literal)
  (string_literal)
] @opaque

(index_expression
  "[" @anchor) @indent

; impl A
;     for B
(impl_item
  "impl" @anchor
  "for" @indent)

((impl_item
  "impl" @anchor
  type: (_) @indent)
  (#not-same-line? @anchor @indent))

(type_item
  "type" @anchor
  "=" @indent)

; a =
;     b
([
  (assignment_expression
    "=" @anchor
    right: (_) @indent)
  (compound_assignment_expr
    operator: _ @anchor
    right: (_) @indent)
  (const_item
    "=" @anchor
    value: (_) @indent)
  (field_declaration
    ":" @anchor
    type: (_) @indent)
  (field_initializer
    ":" @anchor
    value: (_) @indent)
  (field_pattern
    ":" @anchor
    pattern: (_) @indent)
  (for_expression
    "in" @anchor
    value: (_) @indent)
  (if_expression
    "if" @anchor
    condition: (_) @indent)
  (let_condition
    "=" @anchor
    value: (_) @indent)
  (let_declaration
    "=" @anchor
    value: (_) @indent)
  (match_arm
    "=>" @anchor
    value: (_) @indent)
  (parameter
    ":" @anchor
    type: (_) @indent)
  (static_item
    "=" @anchor
    value: (_) @indent)
  (trait_alias
    "=" @anchor
    bounds: (_) @indent)
  (type_binding
    "=" @anchor
    type: (_) @indent)
  (type_item
    "=" @anchor
    type: (_) @indent)
  (while_expression
    "while" @anchor
    condition: (_) @indent)
]
  (#not-same-line? @anchor @indent)
  (#not-kind-eq? @indent "block"))

; |a|
;     b
((closure_expression
  parameters: (closure_parameters
    "|" @anchor
    .)
  body: (_) @indent)
  (#not-same-line? @anchor @indent)
  (#not-kind-eq? @indent "block"))

((block) @indent
  (#not-has-parent? @indent "closure_expression"))

; a(|b,
;    c| {
;     d
; })
(closure_expression
  body: (block) @indent) @anchor

; A(b)
;     if c =>
((match_pattern
  .
  (_) @anchor
  "if" @indent)
  (#not-same-line? @anchor @indent))

; a
;     .b()
([
  (await_expression
    .
    (_) @_object
    "." @_dot)
  (field_expression
    value: (_) @_object
    "." @_dot)
  (call_expression
    function: (field_expression
      value: (_) @_object
      "." @_dot))
  (call_expression
    function: (generic_function
      function: (field_expression
        value: (_) @_object
        "." @_dot)))
] @indent
  (#not-same-line? @_object @_dot)
  (#not-match? @_object "\\A[^\\n\\r]*[({\\[][\\t ]*[\\n\\r]"))

; c(a(
;     d
; )
; .b())
([
  (await_expression
    .
    (_) @_object
    "." @outdent)
  (field_expression
    value: (_) @_object
    "." @outdent)
] @indent
  (#not-same-line? @_object @outdent)
  (#match? @_object "\\A[^\\n\\r]*[({\\[][\\t ]*[\\n\\r]"))

; |a,
;  b|
((closure_parameters
  "|"
  .
  (_) @anchor
  (_) @_last
  .) @align
  (#not-same-line? @anchor @_last))

; What is left open
(ERROR
  "let" @opener) @indent @extend

; Nothing says yet that it goes on in a block
(_
  (where_clause) @indent @extend
  .
  (MISSING ";"))

(ERROR
  [
    "&&"
    "*"
    "+"
    "-"
    "->"
    "/"
    "<"
    "="
    "=>"
    "||"
  ] @indent @extend)
