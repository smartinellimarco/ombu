[
  (arguments)
  (array_initializer)
  (block)
  (class_body)
  (closure)
  (command_expression)
  (dimension)
  (enum_body)
  (index_expression)
  (list)
  (map)
  (parameters)
  (parenthesized_expression)
  (resources)
  (switch_body)
  (switch_case)
  (tuple)
  (variables)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (block_comment)
  (string)
] @opaque

; What goes below a `case`, before it has anything
(switch_case
  [
    "->"
    ":"
  ] @indent @extend)

((binary_expression) @indent
  (#not-has-ancestor? @indent "parenthesized_expression"))

((ternary_expression) @indent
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

; A chain that goes on in the next line
([
  (member_expression
    object: (_) @_object
    .
    _ @_dot)
  (call_expression
    function: (member_expression
      object: (_) @_object
      .
      _ @_dot))
  (call_expression
    function: (call_expression
      function: (member_expression
        object: (_) @_object
        .
        _ @_dot)))
] @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

([
  (member_expression
    object: (call_expression
      [
        (arguments
          ")" @_end)
        (closure
          "}" @_end)
      ])
    .
    _ @_dot)
  (call_expression
    function: (member_expression
      object: (call_expression
        [
          (arguments
            ")" @_end)
          (closure
            "}" @_end)
        ])
      .
      _ @_dot))
  (call_expression
    function: (call_expression
      function: (member_expression
        object: (call_expression
          [
            (arguments
              ")" @_end)
            (closure
              "}" @_end)
          ])
        .
        _ @_dot)))
] @indent
  (#not-same-line? @_end @_dot))

; What goes below its sign
((variable
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  right: (_) @_value) @indent
  (#not-same-line? @indent @_value))

; What comes after a case is still in it, until something leaves it
(switch_case) @extend

(switch_case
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
    "("
    ","
    "->"
    "="
    "["
    "else"
    "{"
  ] @indent @extend)
