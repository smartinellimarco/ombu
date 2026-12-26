; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (braced_expression)
  (parameters)
  (parenthesized_expression)
] @indent

((binary_operator
  rhs: (_) @_right) @indent
  (#not-kind-eq? @_right "function_definition"))

((if_statement
  ")" @anchor
  consequence: (_) @indent)
  (#not-kind-eq? @indent "braced_expression"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "braced_expression"))

((for_statement
  ")" @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "braced_expression"))

((while_statement
  ")" @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "braced_expression"))

((repeat_statement
  "repeat" @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "braced_expression"))

((function_definition
  (parameters) @anchor
  body: (_) @indent)
  (#not-kind-eq? @indent "braced_expression"))

; f <- function(a,
;               b) {
((parameters
  "("
  .
  (_) @anchor) @align
  (#same-line? @align @anchor))

[
  ")"
  "]"
  "]]"
  "}"
] @outdent

(string) @opaque

; What is left open
((ERROR
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))

; a <- b +
;   c
(ERROR
  [
    "!="
    "&"
    "&&"
    "*"
    "+"
    "-"
    "->"
    "->>"
    "/"
    ":"
    "<"
    "<-"
    "<<-"
    "<="
    "="
    "=="
    ">"
    ">="
    "?"
    "^"
    "|"
    "||"
    "|>"
    "~"
    "special"
  ] @indent @extend .)

; if (a)
;   b
(ERROR
  [
    "for"
    "if"
    "while"
  ] @anchor
  .
  "("
  ")" @indent @extend .)

(ERROR
  [
    "else"
    "repeat"
  ] @indent @extend .)

(ERROR
  [
    "\\"
    "function"
  ] @anchor
  .
  (parameters
    ")" @indent @extend .) .)
