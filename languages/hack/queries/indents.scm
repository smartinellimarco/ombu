[
  (arguments)
  (array)
  (attribute_modifier)
  (braced_expression)
  (capability_list)
  (collection)
  (compound_statement)
  (list_expression)
  (member_declarations)
  (parameters)
  (parenthesized_expression)
  (shape)
  (shape_type_specifier)
  (switch_case)
  (switch_default)
  (tuple)
  (tuple_type_specifier)
  (type_arguments)
  (type_parameters)
  (xhp_expression)
  (xhp_open)
  (xhp_open_close)
] @indent

; Their attributes go above, at the same level
(abstract_enum_class_declaration
  "{" @anchor) @indent

(enum_class_declaration
  "{" @anchor) @indent

(enum_declaration
  "{" @anchor) @indent

(switch_statement
  "{" @anchor) @indent

(trait_use_clause
  "{" @anchor) @indent

(use_statement
  "{" @anchor) @indent

[
  ")"
  "]"
  "}"
  (xhp_close)
] @outdent

(type_arguments
  ">" @outdent)

(type_parameters
  ">" @outdent)

(xhp_open
  ">" @outdent)

(xhp_open_close
  "/>" @outdent)

[
  (comment)
  (heredoc)
  (string)
] @opaque

; What goes below a `case`, before it has anything
(switch_case
  ":" @indent @extend)

(switch_default
  ":" @indent @extend)

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

((return_statement
  (_) @_value) @indent
  (#not-kind-eq? @_value "anonymous_function_expression" "lambda_expression"))

((lambda_expression
  "==>" @_sign
  body: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; A chain that goes on in the next line
([
  (call_expression
    function: (selection_expression
      .
      (_) @_object
      selection_operator: _ @_dot))
  (selection_expression
    .
    (_) @_object
    selection_operator: _ @_dot)
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

([
  (call_expression
    function: (selection_expression
      .
      (call_expression
        (arguments
          ")" @_end))
      selection_operator: _ @_dot))
  (selection_expression
    .
    (call_expression
      (arguments
        ")" @_end))
    selection_operator: _ @_dot)
] @indent
  (#not-same-line? @_end @_dot))
