; From Helix (MPL-2.0).

[
  (additive_expression)
  (anonymous_initializer)
  (assignment)
  (catch_block)
  (check_expression)
  (class_body)
  (comparison_expression)
  (conjunction_expression)
  (control_structure_body)
  (disjunction_expression)
  (elvis_expression)
  (enum_class_body)
  (equality_expression)
  (finally_block)
  (function_body)
  (function_value_parameters)
  (infix_expression)
  (lambda_literal)
  (multiplicative_expression)
  (primary_constructor)
  (property_declaration)
  (range_expression)
  (secondary_constructor)
  (try_expression)
  (value_arguments)
  (when_expression)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (multiline_comment)
  (string_literal)
] @opaque

; A chain that goes on in the next line
([
  (navigation_expression
    .
    (_) @_object
    (navigation_suffix
      [
        "."
        "?."
      ] @_dot))
  (call_expression
    .
    (navigation_expression
      .
      (_) @_object
      (navigation_suffix
        [
          "."
          "?."
        ] @_dot)))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

((call_expression
  .
  (navigation_expression
    .
    (call_expression
      (call_suffix
        [
          (value_arguments
            ")" @_end)
          (annotated_lambda
            (lambda_literal
              "}" @_end))
        ]))
    (navigation_suffix
      [
        "."
        "?."
      ] @_dot))) @indent
  (#not-same-line? @_end @_dot))

; What is left open
(ERROR
  [
    "="
    "else"
  ] @indent @extend)
