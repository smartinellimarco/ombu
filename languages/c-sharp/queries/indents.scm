; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (accessor_list)
  (anonymous_object_creation_expression)
  (argument_list)
  (array_creation_expression)
  (arrow_expression_clause)
  (attribute_argument_list)
  (base_list)
  (block)
  (bracketed_argument_list)
  (collection_expression)
  (conditional_expression)
  (declaration_list)
  (enum_member_declaration_list)
  (extension_body)
  (initializer_expression)
  (parameter_list)
  (parenthesized_expression)
  (property_pattern_clause)
  (switch_body)
  (switch_section)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (raw_string_literal)
  (verbatim_string_literal)
] @opaque

; What goes below a `case`, before it has anything
(switch_section
  ":" @indent @extend)

"#" @margin

(switch_expression
  "{" @anchor) @indent

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

([
  (member_access_expression
    expression: (_) @_object
    "." @_dot)
  (invocation_expression
    function: (member_access_expression
      expression: (_) @_object
      "." @_dot))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

([
  (member_access_expression
    expression: (invocation_expression
      arguments: (argument_list
        ")" @_end))
    "." @_dot)
  (invocation_expression
    function: (member_access_expression
      expression: (invocation_expression
        arguments: (argument_list
          ")" @_end))
      "." @_dot))
] @indent
  (#not-same-line? @_end @_dot))

((variable_declarator
  "=" @_sign
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; if (a)⏎ b();
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(if_statement
  alternative: (_) @indent
  (#not-kind-eq? @indent "block")
  (#not-kind-eq? @indent "if_statement")) @anchor

(_
  body: (_) @indent
  (#has-parent? @indent "do_statement" "for_statement" "foreach_statement" "lock_statement" "using_statement" "while_statement")
  (#not-kind-eq? @indent "block")) @anchor

; What comes after a case is still in it, until something leaves it
(switch_section) @extend

(switch_section
  [
    (break_statement)
    (continue_statement)
    (goto_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  [
    "for"
    "foreach"
    "if"
    "using"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  "=" @opener) @indent @extend

(ERROR
  [
    "=>"
    "do"
    "else"
  ] @indent @extend)

; Nothing ended the statement
(ERROR
  [
    (invocation_expression)
    (variable_declaration)
  ] @indent @extend)
