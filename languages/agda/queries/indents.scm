; A block is a level in from its keyword
[
  (abstract)
  (data)
  (fields)
  (generalize)
  (instance)
  (macro)
  (mutual)
  (opaque)
  (postulate)
  (primitive)
  (private)
  (record)
] @indent @extend

((module) @indent @extend
  (#not-has-parent? @indent "source_file"))

; The one of a file has what it defines in the first column, and one with no name is inside of it
((module
  (module_name
    "_")) @indent @extend
  (#has-parent? @indent "source_file"))

(rhs
  "=") @indent

; module A {b : B}
;          {c : C} where
(module
  "module" @anchor
  (bindings) @indent)

(bindings
  .
  (_) @anchor) @align

[
  (import)
  (open)
] @indent

; f x =
;   g
;     y
(rhs
  "="
  (expr
    (atom)) @indent)

; f x =
;   g x ≡⟨ h ⟩
;   y   ∎
((rhs
  "=" @_sign
  .
  (expr
    .
    (_) @_first
    (atom
      (qid) @_end)
    .
    (_) @outdent))
  (#not-same-line? @_sign @_first)
  (#not-match? @_first "^begin")
  (#match? @_end "[⟨⟩]$"))

; f
;   a
((expr
  (_) @_first
  (atom) @_last .) @extend
  (#not-same-line? @_first @_last)
  (#first-on-line? @_last))

; g x ≡⟨ h ⟩
; y
((expr
  .
  (_) @anchor
  (atom
    (qid) @_end) .) @align @extend
  (#not-match? @anchor "^begin")
  (#match? @_end "[⟨⟩]$"))

; begin
;   g x ≡⟨ h ⟩
;   y
((expr
  .
  (_) @_first
  (atom
    (qid) @_end) .) @extend
  (#match? @_first "^begin")
  (#match? @_end "[⟨⟩]$"))

((expr
  .
  (atom) @_first .) @extend
  (#match? @_first "^begin"))

; a ∙
; b
((expr
  .
  (_) @anchor
  (atom
    (qid) @_sign) .) @align @extend
  (#first-on-line? @anchor)
  (#match? @_sign "^[-+*/<>=&^|$∙∘·≡≢≤≥∧∨×⊎∷⋆⊕⊗∪∩⊓⊔]+$"))

((expr
  .
  (_) @anchor
  (atom
    (qid) @_sign)
  .
  (_) @_next) @align
  (#first-on-line? @anchor)
  (#first-on-line? @_next)
  (#match? @_sign "^[-+*/<>=&^|$∙∘·≡≢≤≥∧∨×⊎∷⋆⊕⊗∪∩⊓⊔]+$"))

(ERROR
  "=" @indent @extend
  .)

; f : A →
;     B
((expr
  .
  (_) @anchor
  [
    "->"
    "→"
  ] @_arrow
  .
  (comment)*
  .
  (_) @_next) @align
  (#not-same-line? @_arrow @_next))

; λ x →
;   …
((lambda
  [
    "->"
    "→"
  ] @_arrow
  .
  (comment)*
  .
  (expr) @_value) @indent
  (#not-same-line? @_arrow @_value))

(lambda
  "where") @indent

(do) @indent

(atom
  [
    "("
    "{"
    "{{"
    "⦃"
  ]) @indent

(let
  "let" @anchor
  (declarations) @indent)

; let a = b
;     c = d
(declarations
  .
  (_) @anchor) @align

; { a = b
; ; c = d
; }
(record_assignments
  "{" @anchor) @align

((record_assignments
  "record" @anchor
  "{" @indent)
  (#not-same-line? @anchor @indent))

(lambda
  "{" @anchor) @align

(import_directive
  "(" @anchor) @align

; What a function defines is a level in from it, with its `where` in a line of its own or not
(function
  (lhs) @anchor
  (where) @indent)

; What is left open
[
  (abstract)
  (instance)
  (mutual)
  (postulate)
  (private)
  (record)
  (where)
] @extend

(ERROR
  [
    "="
    "do"
    "record"
  ] @indent @extend)

; a : {b : C} ->
;     D
(ERROR
  [
    "("
    ":"
    "{"
  ] @_before
  .
  _ @anchor
  [
    "->"
    "→"
  ] @align @extend .)

(comment) @opaque

(ERROR
  "let" @opener
  .
  (declarations
    .
    (_) @anchor)
  (#same-line? @opener @anchor)) @align @extend

(lambda
  "where") @extend

(do) @extend

; module A
;   (b : C) where
(ERROR
  "module" @opener
  .
  (module_name) .) @indent @extend

; module A (b : C)
;          (d : E) where
((ERROR
  "module" @opener
  .
  (module_name)
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))

(ERROR
  "let" @indent @extend .)

; renaming ( a to b
;          ; c to d
((ERROR
  [
    "hiding"
    "renaming"
    "using"
  ] @_word
  .
  "(" @opener @anchor) @align @extend
  (#same-line? @_word @anchor))
