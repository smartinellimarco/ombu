; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (arguments)
  (bitstring)
  (do_block)
  (list)
  (map)
  (stab_clause)
  (tuple)
] @indent

[
  ")"
  ">>"
  "]"
  "after"
  "catch"
  "else"
  "end"
  "rescue"
  "}"
] @outdent

; a ==
;   b
((binary_operator
  left: (_) @anchor
  operator: [
    "!="
    "!=="
    "&&"
    "&&&"
    "*"
    "**"
    "+"
    "-"
    "/"
    "::"
    "<"
    "<-"
    "<="
    "="
    "=="
    "==="
    "=~"
    ">"
    ">="
    "and"
    "in"
    "or"
    "||"
    "|||"
  ] @_operator
  right: (_) @align @indent.always)
  (#not-same-line? @_operator @align))

; a <>
;   b <>
;   c
((binary_operator
  left: (_) @anchor
  operator: [
    "++"
    "+++"
    "--"
    "---"
    "<>"
  ] @_operator
  right: (_) @align @indent.always) @_all
  (#not-same-line? @_operator @align)
  (#not-has-parent? @_all "binary_operator"))

((binary_operator
  operator: [
    "!="
    "!=="
    "&&"
    "&&&"
    "*"
    "**"
    "+"
    "-"
    "/"
    "::"
    "<"
    "<-"
    "<="
    "="
    "=="
    "==="
    "=~"
    ">"
    ">="
    "and"
    "in"
    "or"
    "||"
    "|||"
  ]
  right: (binary_operator
    left: (_) @anchor
    operator: [
      "++"
      "+++"
      "--"
      "---"
      "<>"
    ] @_operator
    right: (_) @align @indent.always))
  (#not-same-line? @_operator @align))

((binary_operator
  left: (_) @anchor
  operator: [
    "++"
    "+++"
    "--"
    "---"
    "<>"
  ]
  right: (binary_operator
    operator: [
      "++"
      "+++"
      "--"
      "---"
      "<>"
    ] @_operator
    right: (_) @align @indent.always))
  (#same-line? @anchor @_operator)
  (#not-same-line? @_operator @align))

((pair
  key: (_) @_key
  value: (_) @_value) @indent
  (#not-same-line? @_key @_value))

; a b,
;   c
((call
  target: (_)
  (arguments
    .
    (_) @anchor
    (_) @align) @_arguments)
  (#not-same-line? @anchor @align)
  (#not-match? @_arguments "^\\("))

; a b == [
;     c
;   ]
((arguments
  .
  (binary_operator) @align.always @anchor) @_arguments
  (#not-match? @_arguments "^\\("))

; a b(
;     c
;   ) do
((call
  target: (_)
  (arguments
    .
    (_) @align.always @anchor) @_arguments
  (do_block))
  (#not-match? @_arguments "^\\("))

; {a,
;  b}
((tuple
  "{" @_open
  .
  (_) @anchor
  (_) @align)
  (#same-line? @_open @anchor)
  (#not-same-line? @anchor @align))

; a b,
;   c: d
((call
  target: (_) @anchor
  (arguments
    (_)
    (keywords) @align .))
  (#not-any-of? @anchor "for" "with")
  (#offset! @anchor 0 2 0 2))

[
  (charlist)
  (sigil)
  (string)
] @opaque

; What is left open
(ERROR
  [
    "do"
    "fn"
  ] @opener) @indent @extend

; `true ->` and `a =`, which nothing follows
(ERROR
  (operator_identifier) @indent @extend)

(stab_clause
  "->" @indent
  (body) @extend
  (#match? @extend "^\\s*$"))

(ERROR
  "->" @indent @extend)

(ERROR
  (identifier) @_before
  .
  [
    (alias)
    (atom)
    (call)
    (string)
  ]
  .
  "," @indent @extend .)

; a ==
(ERROR
  (_) @anchor
  .
  [
    "!="
    "!=="
    "&&"
    "*"
    "+"
    "-"
    "/"
    "::"
    "<"
    "<-"
    "<="
    "="
    "=="
    "==="
    "=~"
    ">"
    ">="
    "and"
    "in"
    "or"
    "||"
    "++"
    "--"
    "<>"
  ] @align @indent.always @extend .)

; a <>
;   b <>
(ERROR
  [
    "++"
    "--"
    "<>"
  ] @_before
  .
  (_) @anchor
  .
  [
    "++"
    "--"
    "<>"
  ] @align @extend .)

; a b == [
(ERROR
  (identifier) @_before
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
    "/"
    "::"
    "<"
    "<-"
    "<="
    "="
    "=="
    "==="
    "=~"
    ">"
    ">="
    "and"
    "in"
    "or"
    "||"
    "++"
    "--"
    "<>"
  ]
  .
  [
    "["
    "{"
  ] @opener) @align @indent.always

; with a <- b,
((ERROR
  (identifier) @_name
  .
  (_) @anchor
  "," @align @extend .)
  (#any-of? @_name "for" "raise" "with"))

; defp a(
((ERROR
  (identifier) @_name
  .
  (identifier) @anchor
  .
  "(" @opener) @align @indent.always
  (#any-of? @_name "def" "defmacro" "defmacrop" "defp"))
