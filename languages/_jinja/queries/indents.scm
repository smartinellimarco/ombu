[
  (block_definition
    body: (block))
  (body_statement
    body: (block))
  (call_statement
    body: (block))
  (filter_statement
    body: (block))
  (for_statement
    body: (block))
  (if_statement
    body: (block))
  (macro_definition
    body: (block))
  (arguments)
  (dict)
  (list)
  (output)
  (parameters)
  (parenthesized_expression)
  (set_statement)
  (tag)
  (tuple)
] @indent

; {% endif %}, and the clauses, that go as deep as what they are of
((_
  "{%" @outdent
  .
  name: (tag_name) @_name)
  (#match? @_name "^end"))

(_
  alternative: (clause) @outdent)

; The ones of a switch have what goes after them
((body_statement
  name: (tag_name) @_name
  alternative: (clause) @indent.always)
  (#eq? @_name "switch"))

(tag
  [
    "%}"
    "+%}"
    "-%}"
    "~%}"
  ] @outdent)

(set_statement
  value: (_)
  [
    "%}"
    "+%}"
    "-%}"
    "~%}"
  ] @outdent)

(output
  [
    "+}}"
    "-}}"
    "}}"
    "~}}"
  ] @outdent)

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "for"
    "if"
  ] @opener) @indent @extend

((ERROR
  (tag_name) @opener
  .
  (_)) @indent @extend
  (#any-of? @opener
    "asyncAll" "asyncEach" "autoescape" "block" "call" "filter" "macro" "raw" "trans" "with"))

(ERROR
  (clause) @outdent)

[
  (comment)
  (raw_text)
] @opaque
