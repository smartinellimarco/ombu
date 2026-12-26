; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (statement_block)
  (switch_statement)
  (return_statement)
] @indent

[
  (switch_case)
  (switch_default)
] @indent

; Handle partially typed code.
(switch_case ":" @indent @extend)
(switch_default ":" @indent @extend)

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_in_statement
    "for" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "statement_block"))

((else_clause
  "else" @anchor
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "comment" "statement_block" "if_statement"))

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

; (a
;   ? b
;   : c)
((parenthesized_expression
  "(" @opener
  (ternary_expression) @_value
  ")" @_end)
  (#not-first-on-line? @_value)
  (#not-first-on-line? @_end))

; ? a
; : (b &&
;     c)
((ternary_expression
  (parenthesized_expression
    (_) @_value) @indent)
  (#not-kind-eq? @_value "ternary_expression"))

((ternary_expression
  (parenthesized_expression
    (ternary_expression) @_value) @indent)
  (#first-on-line? @_value))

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
([
  (for_in_statement
    "(" @opener
    ")" @closer)
  (for_statement
    "(" @opener
    ")" @closer)
] @indent)

; a
;   .b()
;   .c()
([
  (call_expression)
  (member_expression)
  (subscript_expression)
] @indent
  (#breaks-in? @indent "member_expression"))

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
((binary_expression
  operator: _ @_operator) @indent
  (#has-parent? @indent "binary_expression")
  (#kind-eq? @_operator "!=" "!==" "<" "<=" "==" "===" ">" ">="))

; a &&
;   b +
;     c
((binary_expression
  operator: _ @_above
  (binary_expression
    operator: _ @_operator) @indent)
  (#kind-eq? @_above "!=" "!==" "&&" "<" "<=" "==" "===" ">" ">=" "??" "||")
  (#kind-eq? @_operator "%" "*" "**" "+" "-" "/"))

((binary_expression
  operator: _ @_above
  (binary_expression
    operator: _ @_operator) @indent)
  (#kind-eq? @_above "+" "-")
  (#kind-eq? @_operator "%" "*" "**" "/"))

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

; ? {
;       b: c,
;     }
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
  [
    (array)
    (object)
  ] @indent.always)
  (#first-on-line? @_sign)
  (#same-line? @_sign @indent.always))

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
  (_) @anchor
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
  (#same-line? @_before @anchor))

((ERROR
  .
  (_) @anchor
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
  (#same-line? @_error @anchor))

; f(
;   a +
;     b,
;   c +
;     d
((ERROR
  (_) @_callee
  .
  "(" @_open
  .
  (_) @anchor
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
  (#next-to? @_callee @_open)
  (#not-eq? @_callee "Boolean"))

(ERROR
  [
    ","
    "["
  ] @_before
  .
  (_) @anchor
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

; a ?
;   b :
;   c
((ERROR
  "?" @_before
  .
  (_) @anchor
  .
  ":" @align @extend)
  (#not-same-line? @_before @anchor))

; `? {` under what it asks
(ERROR
  (_) @_before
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
  (_) @_before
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
([
  (for_in_statement
    body: (empty_statement) @_nothing)
  (for_statement
    body: (empty_statement) @_nothing)
  (if_statement
    consequence: (empty_statement) @_nothing)
  (while_statement
    body: (empty_statement) @_nothing)
] @indent @extend
  (#match? @_nothing "^\\s*$"))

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

; What does nothing alone goes on:
; a.b
;   .c()
([
  (identifier)
  (member_expression)
] @indent @extend
  (#first-on-line? @indent)
  (#match? @indent "^[\\w$.]+$")
  (#not-has-parent? @indent "ERROR" "binary_expression" "ternary_expression"))

((ERROR
  _ @_before
  .
  [
    (identifier)
    (member_expression)
  ] @indent @extend .)
  (#first-on-line? @indent)
  (#match? @indent "^[\\w$.]+$")
  (#not-kind-eq? @_before "identifier" "jsx_attribute" "jsx_expression" "member_expression" "nested_identifier" "type_parameter"))

; a === b
;   ? c
([
  (binary_expression
    operator: _ @_operator)
  (unary_expression
    operator: _ @_operator)
] @indent @extend
  (#first-on-line? @indent)
  (#one-line? @indent)
  (#not-has-parent? @indent "binary_expression")
  (#kind-eq? @_operator "!" "!=" "!==" "<" "<=" "==" "===" ">" ">=" "in" "instanceof" "typeof"))

((binary_expression
  operator: [
    "&&"
    "??"
    "||"
  ]
  right: (_) @_right) @indent @extend
  (#first-on-line? @indent)
  (#one-line? @indent)
  (#not-has-parent? @indent "binary_expression")
  (#not-kind-eq? @_right "assignment_expression" "await_expression" "call_expression" "parenthesized_expression"))

; : a === b
;   ? c
((ternary_expression
  alternative: (binary_expression
    operator: _ @_operator) @indent @extend)
  (#one-line? @indent)
  (#kind-eq? @_operator "!=" "!==" "&&" "<" "<=" "==" "===" ">" ">=" "in" "instanceof" "||"))

; return a
;   .b()
((return_statement
  (_)) @extend
  (#not-has-parent? @extend if_statement else_clause)
  (#not-match? @extend ";\\s*$"))

(ERROR
  "return" @opener
  .
  (_) .) @indent @extend

; class A
;   extends B {}
(ERROR
  "class" @opener
  .
  (_) .) @indent @extend
