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

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (foreach_statement
    "foreach" @anchor
    body: (_) @indent)
  (if_statement
    .
    "if" @anchor
    [
      body: (_)
      else: (_)
    ] @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "compound_statement"))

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

; a
;   ->b()
;   ->c()
([
  (call_expression)
  (selection_expression)
  (subscript_expression)
] @indent
  (#breaks-in? @indent "selection_expression"))

; What comes after a case is still in it, until something leaves it
[
  (switch_case)
  (switch_default)
] @extend

(switch_case
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

(switch_default
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)

(ERROR
  [
    "for"
    "foreach"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    ":"
    "="
    "==>"
    "=>"
    "?"
    "do"
    "else"
    "return"
  ] @indent @extend)

; An operand that starts its line has the next one under it
((ERROR
  _ @_before
  .
  (_) @_first
  .
  [
    "&&"
    "."
    "||"
  ] @indent @extend)
  (#same-line? @_before @_first))

(ERROR
  .
  _
  .
  [
    "&&"
    "."
    "||"
  ] @indent @extend)

(ERROR
  (xhp_open) @opener) @indent @extend

(ERROR
  "<" @opener
  .
  (xhp_identifier)) @indent @extend
