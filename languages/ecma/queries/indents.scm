; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array)
  (object)
  (arguments)
  (formal_parameters)

  (statement_block)
  (switch_statement)
  (array_pattern)
  (object_pattern)
  (named_imports)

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

; class A
;   extends B {
;   c() {}
; }
((_
  "class" @anchor
  [
    (class_body)
    (class_heritage)
  ] @indent))

(class_body
  "{" @outdent)

; (
;   a
; )
((parenthesized_expression
  (_) @_value) @indent
  (#first-on-line? @_value))

((parenthesized_expression
  (_) @_value) @indent
  (#not-kind-eq? @_value "ternary_expression"))

; but for what is asked beside its bracket
; (a
;   ? b
;   : c)
((parenthesized_expression
  (ternary_expression)
  ")" @_end) @indent
  (#first-on-line? @_end))

; a[
;   b
; ]
((subscript_expression
  "[" @anchor
  [
    (comment)
    index: (_)
    "]"
  ] @indent)
  (#not-same-line? @anchor @indent))

; for (
;   a;
;   b
; ) {}
((for_statement
  "(" @anchor
  [
    condition: (_)
    increment: (_)
    initializer: (_)
    ")"
  ] @indent)
  (#not-same-line? @anchor @indent))

((for_in_statement
  "(" @anchor
  [
    kind: _
    left: (_)
    right: (_)
    ")"
  ] @indent)
  (#not-same-line? @anchor @indent))

; a
;   .b()
;   .c()
([
  (member_expression
    [
      "."
      (optional_chain)
    ] @_dot)
  (call_expression
    function: (member_expression
      [
        "."
        (optional_chain)
      ] @_dot))
  (call_expression
    function: (member_expression
      object: (member_expression
        [
          "."
          (optional_chain)
        ] @_dot)))
] @indent
  (#first-on-line? @_dot))

; The operands of `a && b` go one level into the first, and under it in parentheses and below a sign
((binary_expression) @indent
  (#not-has-parent? @indent
    "binary_expression" "parenthesized_expression" "variable_declarator" "assignment_expression"
    "augmented_assignment_expression" "arrow_function" "field_definition" "public_field_definition" "pair"
    "template_substitution" "ternary_expression" "jsx_expression" "arguments"))

; but for `Boolean(a && b)`, which is as `if (a && b)`
((call_expression
  function: (_) @_function
  arguments: (arguments
    (binary_expression) @indent))
  (#not-eq? @_function "Boolean"))

(new_expression
  arguments: (arguments
    (binary_expression) @indent))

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

; a &&
;   b +
;     c
(binary_expression
  operator: [
    "!="
    "!=="
    "&&"
    "<"
    "<="
    "=="
    "==="
    ">"
    ">="
    "??"
    "||"
  ]
  (binary_expression
    operator: [
      "%"
      "*"
      "**"
      "+"
      "-"
      "/"
    ]) @indent)

(binary_expression
  operator: [
    "+"
    "-"
  ]
  (binary_expression
    operator: [
      "%"
      "*"
      "**"
      "/"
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
  [
    (comment)
    body: (_)
  ] @indent) @anchor
  (#not-same-line? @_sign @indent)
  (#not-kind-eq? @indent "arrow_function"))

; a = (b) =>
;   (c) =>
;   (d) => e
((arrow_function
  "=>" @_sign
  body: (arrow_function) @indent) @anchor
  (#not-same-line? @_sign @indent)
  (#not-first-on-line? @anchor))

(arguments
  (arrow_function
    "=>" @_sign
    body: (arrow_function) @indent) @anchor
  (#not-same-line? @_sign @indent)
  (#first-on-line? @anchor))
; a &&
; b
;   ? c
;   : d
((ternary_expression
  condition: (_) @anchor
  "?" @indent)
  (#first-on-line? @indent))

((ternary_expression
  condition: (_) @anchor
  "?" @_sign
  [
    ":"
    (_)
  ] @indent)
  (#first-on-line? @_sign))

; a ?
;   b :
;   c
((ternary_expression
  condition: (_) @anchor
  [
    ":"
    "?"
  ] @_sign
  .
  [
    (comment)
    (html_comment)
  ]*
  .
  (_) @indent)
  (#not-first-on-line? @_sign)
  (#not-same-line? @_sign @indent))

; ? // a
;   b
((ternary_expression
  [
    ":"
    "?"
  ] @anchor
  .
  [
    (comment)
    (html_comment)
  ]+
  .
  (_) @indent)
  (#first-on-line? @anchor)
  (#not-same-line? @anchor @indent))

; ? b(
;     c
;   )
((ternary_expression
  [
    ":"
    "?"
  ] @_sign
  .
  [
    (comment)
    (html_comment)
  ]*
  .
  (_) @indent.always)
  (#first-on-line? @_sign)
  (#same-line? @_sign @indent.always)
  (#not-kind-eq? @indent.always "binary_expression" "parenthesized_expression" "ternary_expression"))

((ternary_expression
  [
    ":"
    "?"
  ] @_sign
  .
  [
    (comment)
    (html_comment)
  ]*
  .
  (parenthesized_expression
    (_) @_value) @indent.always)
  (#first-on-line? @_sign)
  (#same-line? @_sign @indent.always)
  (#not-kind-eq? @_value "binary_expression" "ternary_expression"))

; ? (
;     b && c
;   )
((ternary_expression
  [
    ":"
    "?"
  ] @_sign
  .
  [
    (comment)
    (html_comment)
  ]*
  .
  (parenthesized_expression
    (_) @_value) @indent.always)
  (#first-on-line? @_sign)
  (#same-line? @_sign @indent.always)
  (#first-on-line? @_value)
  (#kind-eq? @_value "binary_expression" "ternary_expression"))

; : b(
;     c
;   ) ||
;   d
((ternary_expression
  [
    ":"
    "?"
  ] @_sign
  .
  [
    (binary_expression
      left: (call_expression) @indent.always)
    (binary_expression
      left: (binary_expression
        left: (call_expression) @indent.always))
    (ternary_expression
      condition: (binary_expression
        left: (call_expression) @indent.always))
    (ternary_expression
      condition: (binary_expression
        left: (binary_expression
          left: (call_expression) @indent.always)))
    (parenthesized_expression
      (binary_expression
        left: [
          (call_expression)
          (subscript_expression)
        ] @indent.always))
  ])
  (#first-on-line? @_sign)
  (#same-line? @_sign @indent.always))

; ? b &&
;   c
(ternary_expression
  consequence: [
    (binary_expression)
    (ternary_expression
      condition: (binary_expression))
  ] @indent)

(ternary_expression
  alternative: (binary_expression) @indent)

; return a
;   ? b &&
;       c
;   : d
(_
  [
    (ternary_expression
      consequence: (binary_expression) @indent.always)
    (ternary_expression
      alternative: (binary_expression) @indent.always)
  ] @_ternary
  (#has-parent? @_ternary "arguments" "return_statement" "throw_statement"))

(arguments
  (ternary_expression
    condition: (binary_expression) @indent))

; : b &&
;     c
;   ? d
(ternary_expression
  alternative: (ternary_expression
    condition: (binary_expression) @indent))

(ternary_expression
  alternative: (ternary_expression
    condition: (binary_expression) @indent.always
    "?" @_sign)
  (#first-on-line? @_sign))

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
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    ":"
    "="
    "=>"
    "?"
    "do"
    "else"
  ] @indent @extend)

; An operand that starts its line has the next one under it
((ERROR
  _ @_before
  .
  (_) @_first
  .
  [
    "!="
    "!=="
    "&&"
    "*"
    "+"
    "-"
    "<"
    "<="
    "=="
    "==="
    ">"
    ">="
    "??"
    "||"
  ] @indent @extend)
  (#same-line? @_before @_first))

((ERROR
  .
  (_) @_first
  .
  [
    "!="
    "!=="
    "&&"
    "*"
    "+"
    "-"
    "<"
    "<="
    "=="
    "==="
    ">"
    ">="
    "??"
    "||"
  ] @indent @extend) @_error
  (#same-line? @_error @_first))

((ERROR
  (_)
  .
  "(" @_bracket
  .
  (_) @_first
  .
  [
    "!="
    "!=="
    "&&"
    "*"
    "+"
    "-"
    "<"
    "<="
    "=="
    "==="
    ">"
    ">="
    "??"
    "||"
  ] @indent @extend)
  (#same-line? @_bracket @_first))

; `? {` under what it asks
(ERROR
  (_)
  .
  [
    ":"
    "?"
  ] @_sign
  .
  [
    "["
    "{"
  ] @opener
  (#first-on-line? @_sign)) @indent @indent.always

(ERROR
  (_)
  .
  [
    ":"
    "?"
  ] @_sign
  .
  (identifier)
  .
  "(" @opener
  (#first-on-line? @_sign)) @indent @indent.always

; The body is still to come
[
  (for_in_statement
    !body)
  (for_statement
    !body)
  (if_statement
    !consequence)
  (while_statement
    !body)
] @indent @extend
