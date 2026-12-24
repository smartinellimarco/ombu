; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array)
  (object)
  (arguments)
  (formal_parameters)

  (statement_block)
  (switch_statement)
  (object_pattern)
  (class_body)
  (named_imports)

  (parenthesized_expression)
  (return_statement)
  (template_substitution)
  (export_clause)

] @indent

[
  (switch_case)
  (switch_default)
] @indent

; Handle partially typed code.
(switch_case ":" @indent @extend)
(switch_default ":" @indent @extend)

[
  "}"
  "]"
  ")"
] @outdent

; Single-statement bodies without braces (if/else/while/for/do). Indent the
; statement node so a newline typed after the header indents — capturing the
; body child alone only reindents existing lines, since the typing-direction
; walk reaches the statement, not its body child. The else-bearing if keeps the
; consequence-child form (scope all) so the `else` line itself isn't indented;
; a braceless else/do body is handled via its own node for the same reason.
(if_statement
  consequence: (_) @_body
  (#not-kind-eq? @_body "statement_block")
  !alternative) @indent
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "statement_block")
  alternative: (_)) @anchor
(else_clause
  (_) @_body
  (#not-kind-eq? @_body "statement_block")
  (#not-kind-eq? @_body "if_statement")) @indent
(while_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent
(for_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent
(for_in_statement
  body: (_) @_body
  (#not-kind-eq? @_body "statement_block")) @indent
(do_statement
  body: (_) @indent
  (#not-kind-eq? @indent "statement_block")) @anchor

[
  (comment)
  (html_comment)
  (template_string)
] @opaque

; A chain that goes on in the next line, `a.b()` and below `.c()`
([
  (member_expression
    object: (_) @_object
    [
      "."
      (optional_chain)
    ] @_dot)
  (call_expression
    function: (member_expression
      object: (_) @_object
      [
        "."
        (optional_chain)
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
      (optional_chain)
    ] @_dot)
  (call_expression
    function: (member_expression
      object: (call_expression
        arguments: (arguments
          ")" @_end))
      [
        "."
        (optional_chain)
      ] @_dot))
] @indent
  (#not-same-line? @_end @_dot))

; The operands of `a && b` go one level into the first, and under it in parentheses and below a sign
((binary_expression) @indent
  (#not-has-parent? @indent
    "binary_expression" "parenthesized_expression" "variable_declarator" "assignment_expression"
    "augmented_assignment_expression" "arrow_function" "field_definition" "public_field_definition" "pair"
    "template_substitution"))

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
    ":"
    "="
    "=>"
    "+="
  ] @_sign
  .
  (binary_expression) @indent
  (#same-line? @_sign @indent))

; What goes below its `=`, its `=>` or its condition
((variable_declarator
  "=" @_sign
  value: (_) @_value) @indent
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
  "?" @_sign) @indent
  (#not-same-line? @_condition @_sign))

; and a value that opens a bracket beside the sign counts from where the value is
(ternary_expression
  condition: (_) @_condition
  consequence: [
    (array)
    (arrow_function)
    (call_expression)
    (function_expression)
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
    (new_expression)
    (object)
  ] @indent.always
  (#not-same-line? @_consequence @indent.always))
