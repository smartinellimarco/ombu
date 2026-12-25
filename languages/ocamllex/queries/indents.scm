[
  (lexer_case)
  (lexer_entry)
  (named_regexp)
  (parenthesized_regexp)
  (refill_handler)
] @indent

(lexer_case
  (action) @indent)

(lexer_case
  (action
    "}" @outdent))

[
  (parenthesized_regexp
    ")" @outdent)
  (refill_handler
    "}" @outdent)
]

; | "a"
; | "b" { ... }
((regexp_alternative
  "|" @outdent)
  (#has-ancestor? @outdent lexer_case)
  (#not-has-ancestor? @outdent parenthesized_regexp))

; What is left open
; The code of a header isn't a level in
(ERROR
  "{" @opener
  .
  (ocaml))

(ERROR
  [
    "="
    "parse"
    "shortest"
  ] @indent @extend)

(ERROR
  "|"
  (_) @indent @extend
  .)

(comment) @opaque

(lexer_definition
  (action
    "{" @opener))
