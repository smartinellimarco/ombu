[
  (arguments)
  (array)
  (block)
  (class_body)
  (condition)
  (parameters)
  (parenthesized_expression)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (for_each_statement
    "for" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (repeat_statement
    "repeat" @anchor
    body: (_) @indent)
  (until_statement
    "until" @anchor
    body: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "empty_statement"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "empty_statement" "if_statement"))

; a => b
;   => c;
((expression_statement
  (_) @_first) @indent
  (#not-one-line? @_first))

; What is left open
(ERROR
  [
    "for"
    "if"
    "until"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "do"
    "else"
  ] @indent @extend)

(comment) @opaque

; The parser gives an empty statement to the ones that have none yet
([
  (for_statement
    ")" @indent @extend
    .
    (empty_statement) @_body)
  (if_statement
    (condition) @indent @extend
    .
    (empty_statement) @_body)
  (while_statement
    (condition) @indent @extend
    .
    (empty_statement) @_body)
]
  (#match? @_body "^\\s*$"))

(ERROR
  "<<<" @opener) @indent @extend
