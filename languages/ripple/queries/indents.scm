[
  (arguments)
  (array)
  (array_pattern)
  (class_body)
  (component_body)
  (export_clause)
  (formal_parameters)
  (jsx_element)
  (jsx_expression)
  (jsx_opening_element)
  (jsx_self_closing_element)
  (named_imports)
  (object)
  (object_pattern)
  (object_type)
  (parenthesized_expression)
  (reactive_array)
  (reactive_object)
  (server_block)
  (statement_block)
  (style_element)
  (switch_body)
] @indent

[
  ")"
  "</style>"
  "]"
  "}"
] @outdent

[
  (comment)
  (template_string)
] @opaque

(jsx_closing_element) @outdent

[
  (jsx_self_closing_element
    "/>" @outdent)
  (jsx_opening_element
    ">" @outdent)
]

[
  (switch_case)
  (switch_default)
] @indent @extend

; An `if` or a loop with a single statement below it
((if_statement
  consequence: (_) @_body) @indent
  (#not-kind-eq? @_body "statement_block"))
