; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function_use_clause)
  (arguments)
  (array_creation_expression)
  (case_statement)
  (colon_block)
  (compound_statement)
  (conditional_expression)
  (declaration_list)
  (default_statement)
  (enum_declaration_list)
  (formal_parameters)
  (list_literal)
  (match_block)
  (namespace_use_group)
  (parenthesized_expression)
  (property_hook_list)
  (switch_block)
  (use_list)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (heredoc)
  (nowdoc)
] @opaque

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

(default_statement
  ":" @indent @extend)

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

((return_statement
  (_) @_value) @indent
  (#not-kind-eq? @_value
    "anonymous_function" "arrow_function" "match_expression" "object_creation_expression"))

([
  (member_access_expression
    object: (_) @_object
    "->" @_dot)
  (member_call_expression
    object: (_) @_object
    "->" @_dot)
  (nullsafe_member_call_expression
    object: (_) @_object
    "?->" @_dot)
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

(([
  (member_call_expression
    object: [
      (member_call_expression
        arguments: (arguments
          ")" @_end))
      (scoped_call_expression
        arguments: (arguments
          ")" @_end))
      (function_call_expression
        arguments: (arguments
          ")" @_end))
    ]
    "->" @_dot)
  (nullsafe_member_call_expression
    object: (member_call_expression
      arguments: (arguments
        ")" @_end))
    "?->" @_dot)
] @indent)
  (#not-same-line? @_end @_dot))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))
