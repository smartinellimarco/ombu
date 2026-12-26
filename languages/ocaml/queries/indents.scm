; From Helix (MPL-2.0).

; The arguments go one level in from the function, and what a sign ends goes one level in from its line
[
  (application_expression)
  (assert_expression)
  (class_binding)
  (class_body_type)
  (do_clause)
  (external)
  (fun_expression)
  (guard)
  (item_extension)
  (lazy_expression)
  (let_binding)
  (match_case)
  (method_definition)
  (module_application)
  (object_expression)
  (parenthesized_expression)
  (signature)
  (structure)
  (then_clause)
  (type_binding)
  (value_specification)
  (array_expression)
  (array_pattern)
  (list_expression)
  (list_pattern)
  (record_declaration)
  (record_expression)
  (record_pattern)
] @indent

((else_clause
  expression: (_) @_expression) @indent
  (#not-kind-eq? @_expression "if_expression"))

((else_clause
  "else" @anchor
  expression: (_) @indent)
  (#not-same-line? @anchor @indent))

; module A =
;   F (B)
((module_binding
  "=" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

; f a
;   b
((application_expression
  function: (_) @anchor
  argument: (_) @align @indent.always)
  (#not-same-line? @anchor @align))

; and more can come below
((application_expression
  function: (_) @anchor
  argument: (_) @align @indent.always @extend .)
  (#first-on-line? @align))

; let long
;     (a : int)
;     b
;   =
;   c
((let_binding
  pattern: (_) @anchor
  (parameter) @indent.always)
  (#not-same-line? @anchor @indent.always))

; ~a:
;   b
((labeled_argument
  ":" @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

; { a : int
; ; b : int
; }
([
  (array_expression
    "[|" @anchor
    .
    (_) @_first)
  (array_pattern
    "[|" @anchor
    .
    (_) @_first)
  (list_expression
    "[" @anchor
    .
    (_) @_first)
  (list_pattern
    "[" @anchor
    .
    (_) @_first)
  (record_declaration
    "{" @anchor
    .
    (_) @_first)
  (record_expression
    "{" @anchor
    .
    (_) @_first)
  (record_pattern
    "{" @anchor
    .
    (_) @_first)
] @align @indent.always
  (#same-line? @anchor @_first))

; { a : int;
;   b : int }
([
  (array_expression
    "[|" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (array_pattern
    "[|" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (list_expression
    "[" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (list_pattern
    "[" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (record_declaration
    "{" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (record_expression
    "{" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (record_pattern
    "{" @_open
    .
    (_) @anchor
    ";"
    .
    (_) @align)
  (tuple_expression
    .
    (_) @_open @anchor
    ","
    .
    (_) @align)
]
  (#same-line? @_open @anchor))

; An element and its own lines
[
  (array_expression
    (_) @align @anchor)
  (list_expression
    (_) @align @anchor)
  (tuple_expression
    (_) @align @anchor)
]

(tuple_expression
  (fun_expression) @align @anchor @indent.always)

[
  (constructor_declaration)
  (field_declaration)
  (field_expression)
] @align @anchor @indent.always

; match
;   a
; with
([
  (if_expression
    "if" @anchor
    condition: (_) @align @indent.always)
  (match_expression
    "match" @anchor
    expression: (_) @align @indent.always)
  (try_expression
    "try" @anchor
    expression: (_) @align @indent.always)
]
  (#not-same-line? @anchor @align))

; `(` and what is in it, on the same line
((parenthesized_expression
  "("
  .
  (_) @align @anchor)
  (#not-kind-eq? @anchor "fun_expression" "function_expression" "tuple_expression"))

((application_expression
  function: (_) @_function
  argument: (parenthesized_expression
    "("
    .
    (fun_expression) @align @anchor @indent.always))
  (#not-same-line? @_function @anchor))

((application_expression
  function: (_) @_function
  argument: (parenthesized_expression
    "("
    .
    (function_expression) @align @anchor))
  (#not-same-line? @_function @anchor))

; ( a
; , b
; )
((parenthesized_expression
  "(" @anchor
  .
  (tuple_expression)) @align)

[
  (array_expression
    ";" @outdent)
  (array_pattern
    ";" @outdent)
  (list_expression
    ";" @outdent)
  (list_pattern
    ";" @outdent)
  (record_declaration
    ";" @outdent)
  (record_expression
    ";" @outdent)
  (record_pattern
    ";" @outdent)
]

[
  "}"
  ")"
  "]"
  "|]"
  "done"
  "end"
] @outdent

; One more case, below the last one
[
  (function_expression)
  (match_expression)
  (try_expression)
  (variant_declaration)
] @extend

((if_expression
  "if" @_if
  (then_clause) @_then .) @extend
  (#not-same-line? @_if @_then))

; What is left open
((module_binding
  "="
  (module_path
    (module_name) @_nothing)) @indent @extend
  (#eq? @_nothing ""))

(ERROR
  [
    "begin"
    "object"
    "sig"
    "struct"
  ] @opener) @indent @extend

(ERROR
  [
    "->"
    "="
    "do"
    "else"
    "if"
    "let"
    "match"
    "then"
    "try"
  ] @indent @extend)

(ERROR
  (constructor_name) @anchor
  .
  "of" @align @indent.always @extend)

(_
  (type_definition
    (type_binding
      (variant_declaration
        (constructor_declaration) @anchor .) .) .)
  .
  (ERROR
    "of" @align @indent.always @extend))

(ERROR
  (field_path) @anchor
  .
  "=" @align @indent.always @extend)

((ERROR
  "(" @opener
  .
  "match" @anchor) @align @extend
  (#same-line? @opener @anchor))

; let a
(let_binding
  [
    (parameter)
    (value_name)
  ] @extend .)

; a;
(sequence_expression
  ";" @extend .)

; f ~a:
;   b
(ERROR
  ":" @indent @extend .)

; let a = function
;   | b
((ERROR
  _ @_before
  .
  "function" @indent @extend .)
  (#not-first-on-line? @_before))

;   [ a (function
;       | b
((ERROR
  [
    "("
    ";"
    "["
  ] @_open
  .
  (_) @anchor
  "function" @align @indent.always @extend .)
  (#same-line? @anchor @align))

; >>= function
; | a
((ERROR
  _ @_before
  .
  "function" @extend .)
  (#first-on-line? @_before))

; A name of a module that is all a line has is a function, and what it takes is below it
((value_path
  (module_path) @anchor) @align @indent.always @extend
  (#first-on-line? @anchor))

((list_expression
  .
  "[" @_open
  .
  (value_path
    (module_path) @anchor) @align @indent.always @extend)
  (#first-on-line? @_open)
  (#same-line? @_open @anchor))

((parenthesized_expression
  .
  "(" @_open
  .
  (value_path
    (module_path) @anchor) @align @indent.always @extend)
  (#first-on-line? @_open)
  (#same-line? @_open @anchor))

((ERROR
  [
    "("
    "["
  ] @_open
  .
  (value_path
    (module_path) @anchor) @align @indent.always @extend .)
  (#first-on-line? @_open)
  (#same-line? @_open @anchor))

((ERROR
  "(" @anchor
  .
  "try" @align @indent.always @extend .)
  (#same-line? @anchor @align)
  (#offset! @anchor 0 1 0 1))

; What a binding has goes on in the error
(_
  (let_binding) @anchor
  .
  (ERROR) @indent @extend)

(comment) @opaque
