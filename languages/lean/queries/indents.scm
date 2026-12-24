; What a declaration says of itself goes two levels in, and its body one
([
  (declaration
    [
      "abbrev"
      "axiom"
      "def"
      "example"
      "instance"
      "lemma"
      "opaque"
      "theorem"
    ] @anchor)
  (inductive
    [
      "coinductive"
      "inductive"
    ] @anchor)
  (structure
    [
      "class"
      "structure"
    ] @anchor)
] @indent)

(declaration
  [
    "abbrev"
    "axiom"
    "def"
    "example"
    "instance"
    "lemma"
    "opaque"
    "theorem"
  ] @anchor
  [
    (braces)
    (list)
    (parens)
    (type)
  ] @indent.always)

(inductive
  [
    "coinductive"
    "inductive"
  ] @anchor
  [
    (braces)
    (list)
    (parens)
    (type)
  ] @indent.always)

(structure
  [
    "class"
    "structure"
  ] @anchor
  [
    (braces)
    (list)
    (parens)
    (type)
  ] @indent.always)

[
  (alternative)
  (bullet)
  (choice)
  (step)
] @indent

(constructor
  "|" @anchor) @indent

; What documents a field is over it
[
  (field
    .
    [
      (dot_identifier)
      (hole)
      (identifier)
      (parens)
      (splice)
      (string)
    ] @anchor)
  (field
    [
      (attributes)
      (doc_comment)
      (modifier)
    ]
    .
    [
      (dot_identifier)
      (hole)
      (identifier)
      (parens)
      (splice)
      (string)
    ] @anchor)
] @indent

(command
  name: (_) @anchor
  !command) @indent

; A statement opens a level where it starts, unless what it is the body of starts there. The `|` of a
; `match` are under it.
((_
  [
    ":="
    "=>"
    "do"
    "else"
    "finally"
    "repeat"
    "then"
    "try"
    (operator)
  ] @_opener
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  body: (body
    [
      (assignment)
      (let)
      (suffices)
    ] @indent))
  (#not-same-line? @_opener @indent))

((_
  [
    ":="
    "=>"
    "do"
    "else"
    "finally"
    "repeat"
    "then"
    "try"
    (operator)
  ] @_opener
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  body: (body
    (term
      .
      (_) @_first) @indent))
  (#not-same-line? @_opener @indent)
  (#not-kind-eq? @_first "match"))

((_
  [
    "("
    "."
    "=>"
    "["
    "by"
    "decreasing_by"
    "else"
    "finally"
    "then"
    "{"
    "|"
    "·"
    (identifier)
  ] @_opener
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  body: (tactics
    [
      (calc)
      (combined)
      (first)
      (group)
      (if)
      (let)
      (show)
      (splice)
      (suffices)
      (tactic
        !alternatives)
    ] @indent))
  (#not-same-line? @_opener @indent))

[
  (combined)
  (group)
] @indent

; `{ a := b }`
[
  (anonymous
    ":=" @anchor
    .
    body: (_) @indent)
  (braces
    ":=" @anchor
    .
    body: (_) @indent)
  (parens
    ":=" @anchor
    .
    body: (_) @indent)
  (updates
    ":=" @anchor
    .
    body: (_) @indent)
]

(let_block
  (_) @indent)

((term) @indent
  (#not-has-parent? @indent "body"))

[
  (anonymous)
  (braces)
  (group)
  (list)
  (parens)
  (quotation)
  (splice)
] @indent

; `| a` and `| b => c` are one
(alternative
  "|"
  "|" @outdent)

[
  ")"
  "]"
  "catch"
  "decreasing_by"
  "else"
  "finally"
  "termination_by"
  "}"
  "⟩"
] @outdent

(where
  "where" @outdent)

(computed_fields
  "with" @outdent)

; What has lines goes on under them
([
  (alternative)
  (assignment)
  (bullet)
  (by)
  (calc)
  (combined)
  (computed_fields)
  (declaration)
  (do)
  (field)
  (for)
  (fun)
  (if)
  (inductive)
  (let)
  (match)
  (repeat)
  (structure)
  (try)
  (unless)
  (where)
  (while)
] @extend
  (#not-one-line? @extend))

(type
  ":" @extend
  .)

[
  (block_comment)
  (doc_comment)
  (jsx)
  (module_doc)
  (string)
] @opaque
