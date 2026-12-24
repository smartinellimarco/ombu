[
  (arguments)
  (array)
  (array_pattern)
  (class_body)
  (component_body)
  (enum_body)
  (export_clause)
  (formal_parameters)
  (interface_body)
  (jsx_element)
  (jsx_expression)
  (jsx_fragment)
  (jsx_self_closing_element)
  (jsx_statement_container)
  (jsx_switch_body)
  (jsx_template_block)
  (module_body)
  (named_imports)
  (object)
  (object_pattern)
  (object_type)
  (parenthesized_expression)
  (parenthesized_type)
  (script_element)
  (statement_block)
  (style_element)
  (switch_body)
  (template_substitution)
  (tuple_type)
  (type_arguments)
  (type_parameters)
] @indent

[
  (switch_case)
  (switch_default)
] @indent

; What is being typed after a `case`
(switch_case ":" @indent @extend)
(switch_default ":" @indent @extend)

[
  ")"
  "</style>"
  "]"
  "}"
] @outdent

(type_arguments
  ">" @outdent)

(type_parameters
  ">" @outdent)

[
  (jsx_closing_element)
  (jsx_closing_fragment)
] @outdent

(jsx_opening_element
  ">" @outdent)

(jsx_self_closing_element
  "/>" @outdent)

(script_element
  [
    "/>"
    "</"
  ] @outdent)

(style_element
  "/>" @outdent)

[
  (comment)
  (template_string)
] @opaque

; A body with no braces goes under its header
(if_statement
  consequence: (_) @_body
  (#not-kind-eq? @_body "statement_block")
  !alternative) @indent

(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "statement_block")
  alternative: (_)) @anchor

(if_statement
  "else" @anchor
  alternative: (_) @indent
  (#not-kind-eq? @indent "if_statement" "statement_block"))

(while_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent

(for_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent

(for_in_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent

(for_of_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent

; A chain that goes on in the next line, `a.b()` and below `.c()`
([
  (member_expression
    object: (_) @_object
    [
      "."
      "?."
    ] @_dot)
  (call_expression
    function: (member_expression
      object: (_) @_object
      [
        "."
        "?."
      ] @_dot))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

([
  (member_expression
    object: (call_expression
      arguments: (arguments
        ")" @_end))
    [
      "."
      "?."
    ] @_dot)
  (call_expression
    function: (member_expression
      object: (call_expression
        arguments: (arguments
          ")" @_end))
      [
        "."
        "?."
      ] @_dot))
] @indent
  (#not-same-line? @_end @_dot))

; The operands of `a && b` go one level into the first, and under it in parentheses and below a sign
((binary_expression) @indent
  (#not-has-parent? @indent
    "arrow_function" "assignment_expression" "augmented_assignment_expression" "binary_expression"
    "initializer" "pair" "parenthesized_expression" "template_substitution"))

; a &&
;   b ===
;     c
(binary_expression
  (binary_expression
    operator: [
      "!="
      "!=="
      "<"
      "<="
      "=="
      "==="
      ">"
      ">="
    ]) @indent)

(_
  [
    "+="
    ":"
    "="
    "=>"
  ] @_sign
  .
  (binary_expression) @indent
  (#same-line? @_sign @indent))

; What goes below its `=`, its `=>` or its condition
((initializer
  "=" @_sign
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((augmented_assignment_expression
  operator: _ @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((pair
  ":" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((arrow_function
  "=>" @_sign
  body: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((ternary_expression
  condition: (_) @_condition
  consequence: (_) @_value) @indent
  (#not-same-line? @_condition @_value))

; type A =
;   | B
((type_alias_declaration
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; and a value that opens a bracket beside the sign counts from where the value is
(ternary_expression
  condition: (_) @_condition
  consequence: [
    (array)
    (arrow_function)
    (call_expression)
    (function_expression)
    (jsx_element)
    (jsx_fragment)
    (jsx_self_closing_element)
    (new_expression)
    (object)
  ] @indent.always
  (#not-same-line? @_condition @indent.always))

(ternary_expression
  consequence: (_) @_consequence
  alternative: [
    (array)
    (arrow_function)
    (call_expression)
    (function_expression)
    (jsx_element)
    (jsx_fragment)
    (jsx_self_closing_element)
    (new_expression)
    (object)
  ] @indent.always
  (#not-same-line? @_consequence @indent.always))

; | {
;     a: A;
;   }
(union_type
  .
  "|" @anchor
  .
  (type
    (object_type) @indent.always))

(union_type
  (_) @_before
  "|" @anchor
  .
  (type
    (object_type) @indent.always)
  (#not-same-line? @_before @anchor))

((conditional_type
  left: (_) @_condition
  consequence: (_) @_value) @indent
  (#not-same-line? @_condition @_value))

(conditional_type
  left: (_) @_condition
  consequence: [
    (type
      (generic_type))
    (type
      (object_type))
    (type
      (tuple_type))
  ] @indent.always
  (#not-same-line? @_condition @indent.always))

(conditional_type
  consequence: (_) @_consequence
  alternative: [
    (type
      (generic_type))
    (type
      (object_type))
    (type
      (tuple_type))
  ] @indent.always
  (#not-same-line? @_consequence @indent.always))

; What is left open
(ERROR
  [
    (jsx_opening_element)
    "<style"
  ] @opener) @indent @extend

(ERROR
  (type_parameters) @indent @extend)

(ERROR
  "<" @opener
  .
  (identifier)) @indent @extend
