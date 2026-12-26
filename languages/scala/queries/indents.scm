; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (enum_body)
  (template_body)
] @indent

; A block without braces goes one level in from what has it, and what is deeper goes on
((_
  [
    (enumerators)
    (indented_block)
    (indented_cases)
    (with_template_body)
  ] @indent) @anchor
  (#not-kind-eq? @anchor "colon_argument"))

(call_expression
  (colon_argument
    [
      (indented_block)
      (indented_cases)
    ] @indent)) @anchor

([
  (indented_block)
  (indented_cases)
  (with_template_body)
] @extend
  (#not-has-parent? @extend "lambda_expression"))

[
  (enum_body
    .
    ":")
  (template_body
    .
    ":")
] @extend

((extension_definition) @indent @extend
  (#not-match? @extend "\\}$"))

(template_body
  (end_marker) @outdent @extend.prevent-once)

(extension_definition
  (end_marker) @outdent @extend.prevent-once)

; def f(
;     a: A
; ): B
[
  (class_parameters)
  (parameters)
] @indent.twice

[
  (class_parameters
    ")" @outdent.twice)
  (parameters
    ")" @outdent.twice)
]

[
  (block_comment)
  (interpolated_string)
  (string)
] @opaque

; What goes below a `case`, before it has anything
(case_clause
  "=>" @indent @extend .)

((case_clause) @indent @extend
  (#not-one-line? @extend))

; val a =
;   {
([
  (function_definition
    body: (block) @indent)
  (given_definition
    body: (block) @indent)
  (val_definition
    value: (block) @indent)
  (var_definition
    value: (block) @indent)
] @anchor
  (#first-on-line? @indent))

; f(
;   a =
;     b,
;   c +
;     d
; )
((assignment_expression
  left: (_) @anchor
  right: (_) @_value) @indent
  (#not-same-line? @anchor @_value))

((infix_expression
  operator: (_) @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value)
  (#held-by? @indent "arguments" "assignment_expression" "function_definition" "infix_expression" "val_definition" "var_definition"))

; val a = b +
;   c
((postfix_expression
  (_) @anchor
  (operator_identifier) .) @indent @extend
  (#held-by? @indent "arguments" "assignment_expression" "function_definition" "val_definition" "var_definition"))

; a
;   .b()
;   .c()
([
  (call_expression)
  (field_expression)
  (generic_function)
] @indent
  (#breaks-in? @indent "field_expression"))

; What is left open
(ERROR
  [
    "if"
    "while"
  ] @anchor
  .
  (parenthesized_expression
    ")" @indent @extend .) .)

(ERROR
  "for" @anchor
  .
  "("
  ")" @indent @extend .)

(ERROR
  [
    "="
    "=>"
    "catch"
    "do"
    "else"
    "finally"
    "for"
    "match"
    "then"
    "try"
    "while"
    "yield"
  ] @indent @extend)

((ERROR
  ":" @indent @extend .) @_head
  (#not-match? @_head "\\b(class|def|val|var)\\b[^\\n]*$"))

; def f(
;     a: A
((_
  [
    (class_definition)
    (function_declaration)
  ] @_head
  .
  (ERROR
    .
    "(" @opener) @indent.twice @extend)
  (#not-match? @_head "\\bextends\\b"))

(ERROR
  [
    "class"
    "def"
  ] @_before
  .
  (_)?
  .
  "(" @opener) @indent.twice @extend

; extension (a: B)
;   def c
((call_expression
  function: (identifier
    "extension")
  arguments: (arguments
    .
    (ascription_expression)
    .)) @indent @extend)

; trait A
;     extends B
;     with C {
;   def d: E
; }
(_
  [
    "class"
    "object"
    "trait"
  ] @anchor
  (extends_clause) @indent.twice)

((_
  [
    "class"
    "object"
    "trait"
  ] @anchor
  (extends_clause) @indent.twice @extend .)
  (#first-on-line? @extend))

([
  (class_definition
    name: (_) .)
  (object_definition
    name: (_) .)
  (trait_definition
    name: (_) .)
] @indent.twice @extend
  (#not-match? @indent.twice "^case\\b"))

((ERROR
  [
    "extends"
    "with"
  ] @indent.twice @extend .) @_head
  (#match? @_head "^(extends|with)\\b|\\b(class|object|trait)\\b"))

((ERROR
  "with" @indent @extend .) @_head
  (#not-match? @_head "^(extends|with)\\b|\\b(class|object|trait)\\b"))
