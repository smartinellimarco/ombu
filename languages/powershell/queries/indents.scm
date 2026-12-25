[
  (command)
  (index_expression)
  (invocation_expression)
  (member_expression)
  (ternary_expression)
] @indent

(assignment
  right: (binary_expression) @indent)

(hash_entry
  value: (binary_expression) @indent)

((pipeline) @indent
  (#not-has-parent? @indent "assignment"))

((assignment
  (pipeline) @indent)
  (#not-first-on-line? @indent))

; $a =
;     b
((assignment
  "=" @_sign
  .
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment
  right: (_) @_value) @indent
  (#eq? @_value ""))

; What is left open
; What a line that ends in one goes on with
(ERROR
  "=" @indent @extend)

(ERROR
  _ @_before
  .
  "|" @indent @extend)

[
  (_
    (_) @anchor
    .
    (ERROR
      .
      "|" @indent @extend))
  (ERROR
    (_) @anchor
    .
    (ERROR
      .
      "|" @indent @extend))
]

; $a.b().
;     c()
[
  (_
    (_) @anchor
    .
    (ERROR
      .
      "." @indent @extend .))
  (ERROR
    (_) @anchor
    .
    (ERROR
      .
      "." @indent @extend .))
  (ERROR
    (_) @anchor
    .
    "." @indent @extend .)
]

; $a = $b -and
;     $c
(ERROR
  "=" @_sign
  .
  (_) @anchor
  .
  (operator) @indent @extend)

(ERROR
  "=" @_sign
  .
  (binary_expression) @indent)

; $a -and
; $b
(ERROR
  _ @_before
  .
  (_) @anchor
  .
  (operator) @align @extend
  (#not-kind-eq? @_before "(" "="))

; a |
;     b |
;     c
((ERROR
  "|" @_before
  .
  (_) @anchor
  "|" @align @extend)
  (#next-to? @_before @anchor)
  (#first-on-line? @anchor)
  (#same-line? @anchor @align))

; a |
;     b {
;         c
;     } |
;     d
((ERROR
  "|" @_before
  .
  (_) @anchor
  .
  "|" @align @extend)
  (#next-to? @_before @anchor)
  (#first-on-line? @anchor)
  (#not-same-line? @anchor @align))

((ERROR) @indent @extend
  (#match? @extend "`\\s*$"))

[
  (comment)
  (here_string)
  (string)
  (verbatim_here_string)
  (verbatim_string)
] @opaque
