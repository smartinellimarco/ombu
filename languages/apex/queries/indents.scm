; inherits: _soql,_sosl

[
  (accessor_list)
  (annotation_argument_list)
  (argument_list)
  (array_initializer)
  (block)
  (class_body)
  (constructor_body)
  (element_value_array_initializer)
  (enum_body)
  (formal_parameters)
  (interface_body)
  (map_initializer)
  (parenthesized_expression)
  (query_expression)
  (switch_block)
] @indent

; The body goes one level into the trigger, however many lines are over its brace
(trigger_declaration
  body: (trigger_body
    (block) @align @indent.always)) @anchor

(trigger_declaration
  "(" @anchor) @indent

(annotation_argument_list
  ")" @outdent)

(argument_list
  ")" @outdent)

(formal_parameters
  ")" @outdent)

(parenthesized_expression
  ")" @outdent)

(trigger_declaration
  ")" @outdent)

[
  "]"
  "}"
] @outdent

[
  (block_comment)
  (multi_line_string_literal)
] @opaque

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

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
  (assignment_operator) @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  operator: (_) @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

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
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    ":"
    "="
    "?"
    "FROM"
    "SELECT"
    "WHERE"
    "do"
    "else"
    "||"
  ] @indent @extend)

; Nothing ended the statement
(ERROR
  [
    (method_invocation)
    (object_creation_expression)
    (variable_declarator)
  ] @indent @extend)
