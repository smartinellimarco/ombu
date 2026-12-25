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

((command
  name: (_) @anchor
  !command) @indent
  (#not-eq? @anchor "")
  (#not-match? @indent "@\\[[^]]*\\]\\s*$"))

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

(combined) @indent

; `{ a := b }`
[
  (anonymous
    ":=" @anchor
    .
    [
      (block_comment)
      (line_comment)
    ]*
    .
    body: (_) @indent)
  (braces
    ":=" @anchor
    .
    [
      (block_comment)
      (line_comment)
    ]*
    .
    body: (_) @indent)
  (parens
    ":=" @anchor
    .
    [
      (block_comment)
      (line_comment)
    ]*
    .
    body: (_) @indent)
  (updates
    ":=" @anchor
    .
    [
      (block_comment)
      (line_comment)
    ]*
    .
    body: (_) @indent)
]

(let_block
  (_) @indent)

((term) @indent
  (#not-has-parent? @indent "body"))

; `| a` and `| b => c` are one
(alternative
  "|"
  "|" @outdent)

[
  "catch"
  "decreasing_by"
  "else"
  "finally"
  "termination_by"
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
  (match)
  (repeat)
  (structure)
  (try)
  (unless)
  (where)
  (while)
] @extend
  (#not-one-line? @extend))

((let) @extend
  (#not-one-line? @extend)
  (#not-match? @extend "\n\\s*([}\\])⟩]+|[|][^\n]*)\\s*$"))

(type
  ":" @extend
  .)

; What is left open
[
  (inductive)
  (structure)
] @extend

(ERROR
  [
    ":="
    "=>"
    "by"
    "do"
    "else"
    "from"
    "then"
    "where"
  ] @indent @extend)

[
  (block_comment)
  (doc_comment)
  (jsx)
  (module_doc)
  (string)
] @opaque

; A signature with no `:=` yet
[
  (declaration
    [
      (braces)
      (list)
      (parens)
      (type)
    ] @extend .)
  (structure
    [
      (braces)
      (list)
      (parens)
      (type)
    ] @extend .)
]

[
  (bullet)
  (calc)
] @extend

; f
;   a
((application
  (_) @_last .) @extend
  (#first-on-line? @_last))

(ERROR
  [
    "·"
    "⟨"
  ] @opener) @indent @extend

; a <|
((term
  (_)
  .
  (operator) @_sign .) @extend
  (#match? @_sign "^([-+*/<>=&^%|$∧∨∣≤≥≠≫≪∘→←↔↦≃≅≡≈∈∉⊆⊂⊔⊓∪∩×⊗⊕•∙▸◁▷⟶⟹⥤]+|<.+>)$"))

((fun
  "=>" @indent @extend
  .
  (body) @_body)
  (#match? @_body "^\\s*$"))

; theorem a
;     (b : c)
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
  .
  (identifier) @indent.always @extend .)

; let a ← match b with
;   | c
((match
  "match" @_start
  "with" @indent @extend .)
  (#not-first-on-line? @_start))

; simpa [a] using
;   b
(tactic
  "using" @indent @extend .)

; macro_rules
;   | a
((command
  .
  (identifier) @indent @extend .)
  (#any-of? @indent "deprecated_module" "elab_rules" "initialize" "macro_rules"))

((command
  .
  (identifier) @_name
  .
  (type) @indent @extend .)
  (#any-of? @_name "elab_rules" "macro_rules"))

; attribute [simp]
;   a
((command
  .
  (command_name) @_name
  .
  (term
    (list)) @indent @extend .)
  (#eq? @_name "attribute"))

; let some a ← b
;   | c
((let
  "let"
  .
  [
    (dot_identifier)
    (identifier)
    (list)
    (quotation)
  ] @_pattern) @indent @extend
  (#match? @_pattern "^(some$|[.`\\[])")
  (#not-match? @indent "\\||^let some\\s*(:|←|$)"))

(ERROR
  "fun" @indent @extend .)
