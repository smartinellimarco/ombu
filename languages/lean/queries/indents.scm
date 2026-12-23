[
  (abbrev)
  (axiom)
  (constant)
  (def)
  (example)
  (inductive)
  (instance)
  (opaque)
  (structure)
  (theorem)
  (match_alt)
  (where_aux_def)
] @indent @extend

; The body of a declaration goes in as much as it does
([
  (by)
  (do_block)
] @indent @extend
  (#not-has-parent? @indent "abbrev" "def" "example" "instance" "theorem"))

(ERROR
  [
    "=>"
    ":="
    "by"
    "do"
    "else"
    "then"
  ] @indent @extend)

(ERROR
  [
    "abbrev"
    "def"
    "instance"
    "lemma"
    "theorem"
  ]
  ":" @indent @indent.always @extend
  .)

[
  (anon_ctor)
  (array_lit)
  (if_then_else)
  (list_lit)
  (paren)
  (set_builder)
  (struct_lit)
  (subtype_lit)
] @indent

[
  ")"
  "]"
  "else"
  "}"
  "⟩"
] @outdent

; What is said before the body goes two levels in
([
  (abbrev
    name: (_) @anchor
    (binders) @indent.always)
  (def
    name: (_) @anchor
    (binders) @indent.always)
  (instance
    name: (_) @anchor
    (binders) @indent.always)
  (theorem
    name: (_) @anchor
    (binders) @indent.always)
])

([
  (abbrev
    name: (_) @anchor
    type: (_) @indent.always)
  (def
    name: (_) @anchor
    type: (_) @indent.always)
  (instance
    name: (_) @anchor
    type: (_) @indent.always)
  (theorem
    name: (_) @anchor
    type: (_) @indent.always)
])

[
  (block_comment)
  (doc_comment)
  (module_doc_comment)
] @opaque
