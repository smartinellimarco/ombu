; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (annotation_argument_list)
  (annotation_type_body)
  (argument_list)
  (array_initializer)
  (block)
  (class_body)
  (constructor_body)
  (element_value_array_initializer)
  (enum_body)
  (formal_parameters)
  (interface_body)
  (module_body)
  (parenthesized_expression)
  (resource_specification)
  (switch_block)
  (switch_block_statement_group)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (block_comment)
  (string_literal)
] @opaque

; What goes below a `case`, before it has anything
(switch_block_statement_group
  ":" @indent @extend)

((binary_expression) @indent
  (#not-first-on-line? @indent))

(ternary_expression) @indent

; class A⏎ extends B, void a()⏎ throws C
([
  (class_declaration
    [
      (permits)
      (super_interfaces)
      (superclass)
    ] @indent)
  (constructor_declaration
    (throws) @indent)
  (enum_declaration
    (super_interfaces) @indent)
  (interface_declaration
    [
      (extends_interfaces)
      (permits)
    ] @indent)
  (method_declaration
    (throws) @indent)
  (record_declaration
    (super_interfaces) @indent)
] @anchor)

((return_statement
  "return" @anchor
  (_) @indent)
  (#not-same-line? @anchor @indent))

(switch_rule
  "->" @anchor
  (expression_statement) @indent)

; A body of one statement, without braces
(if_statement
  consequence: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(if_statement
  alternative: (_) @indent
  (#not-kind-eq? @indent "block" "if_statement")) @anchor

(while_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(for_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(enhanced_for_statement
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

; A chain that goes on in the next line
((method_invocation
  object: (_) @_object
  "." @_dot) @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

((method_invocation
  object: (method_invocation
    arguments: (argument_list
      ")" @_end))
  "." @_dot) @indent
  (#not-same-line? @_end @_dot))

; What goes below its sign
((variable_declarator
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((lambda_expression
  "->" @_sign
  body: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What comes after a case is still in it, until something leaves it
(switch_block_statement_group) @extend

(switch_block_statement_group
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
    (yield_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  (identifier) @anchor
  .
  (formal_parameters)
  .
  (throws) @indent)

(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "->"
    ":"
    "="
    "?"
    "do"
    "else"
  ] @indent @extend)

((ERROR
  (_) @_left
  .
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    "||"
  ] @indent @extend)
  (#not-first-on-line? @_left))

; Nothing ended the statement
(ERROR
  [
    (method_invocation)
    (object_creation_expression)
    (variable_declarator)
  ] @indent @extend)
