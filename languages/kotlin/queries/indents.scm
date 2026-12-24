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
  (range_expression)
  (secondary_constructor)
  (try_expression)
  (value_arguments)
  (when_expression)
] @indent

; An annotation can be in the lines above
(property_declaration
  (binding_pattern_kind) @anchor) @indent

(function_declaration
  "fun" @anchor) @indent

(class_declaration
  [
    "class"
    "interface"
  ] @anchor
  [
    (delegation_specifier)
    (primary_constructor)
  ] @indent)

(object_declaration
  "object" @anchor
  (delegation_specifier) @indent)

(primary_constructor
  "(" @anchor) @indent

; The parser leaves these after the property they are of
((property_declaration) @anchor
  .
  [
    (getter)
    (setter)
  ]*
  .
  [
    (getter)
    (setter)
  ] @indent)

; The parentheses of a condition are of no node
([
  (do_while_statement
    "(" @anchor
    .
    (_) @indent)
  (if_expression
    "(" @anchor
    .
    (_) @indent)
  (while_statement
    "(" @anchor
    .
    (_) @indent)
]
  (#not-same-line? @anchor @indent))

([
  (class_parameter
    "=" @anchor
    .
    (_) @indent)
  (function_value_parameters
    "=" @anchor
    .
    (_) @indent)
  (value_argument
    "=" @anchor
    .
    (_) @indent)
  (when_entry
    "->" @anchor
    .
    (_) @indent)
]
  (#not-same-line? @anchor @indent))

[
  "]"
  "}"
] @outdent

((_
  ")" @outdent) @_in
  (#not-kind-eq? @_in "do_while_statement" "if_expression" "while_statement"))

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

((navigation_expression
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
    ] @_dot)) @indent
  (#not-same-line? @_end @_dot))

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
