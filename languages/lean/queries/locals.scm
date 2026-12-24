[
  (alternative)
  (body)
  (constructor)
  (declaration)
  (derivation)
  (field)
  (for)
  (fun)
  (inductive)
  (let)
  (let_block)
  (quantifier)
  (structure)
  (tactics)
] @local.scope

(identifier) @local.reference

; What is called is a function, whatever it is
(application
  function: (identifier) @_)

; But in a type nothing is called
(type
  (term
    (application
      function: (identifier) @local.reference)))

[
  (attribute
    name: (identifier) @_)
  (command
    name: (identifier) @_)
  (projection
    field: (identifier) @_)
  (tactic
    name: (identifier) @_)
]

; `{ a := b }` and `f (a := b)`
[
  (braces
    (term
      .
      (identifier) @_
      .)
    .
    ":=")
  (parens
    (term
      .
      (identifier) @_
      .)
    .
    ":=")
  (updates
    (term
      .
      (identifier) @_
      .)
    .
    ":=")
]

; `(a b : A)`, `{a : A}` and `[a : A]`, where something takes them
((_
  .
  [
    "("
    "["
    "{"
    "⦃"
  ]
  .
  (term
    [
      (identifier) @local.definition.variable.parameter
      (application
        (identifier) @local.definition.variable.parameter)
    ])
  .
  [
    ")"
    "}"
    (type)
  ]) @_binder
  (#has-parent? @_binder "command" "constructor" "declaration" "derivation" "field" "fun" "inductive" "let" "quantifier" "structure"))

; `(a : A) → B a`
((term
  (_
    .
    [
      "("
      "["
      "{"
      "⦃"
    ]
    .
    (term
      [
        (identifier) @local.definition.variable.parameter
        (application
          (identifier) @local.definition.variable.parameter)
      ])
    .
    (type))
  .
  (operator) @_arrow)
  (#any-of? @_arrow "->" "→"))

; `{α : Type u}`, and `{m : Type → Type}` too
((_
  .
  [
    "("
    "["
    "{"
    "⦃"
  ]
  .
  (term
    [
      (identifier) @local.definition.type.parameter
      (application
        (identifier) @local.definition.type.parameter)
    ])
  .
  (type
    [
      (term
        (identifier) @_sort
        .)
      (term
        (identifier) @_sort
        .
        (operator)
        .)
      (term
        (application
          function: (identifier) @_sort)
        .)
    ])) @_binder
  (#any-of? @_sort "Sort" "Type")
  (#has-parent? @_binder "command" "constructor" "declaration" "derivation" "field" "fun" "inductive" "let" "quantifier" "structure"))

(quantifier
  (identifier) @local.definition.variable.parameter)

(fun
  (identifier) @local.definition.variable.parameter)

; `fun ⟨a, b⟩ => a`
(fun
  [
    (anonymous
      (term
        .
        (identifier) @local.definition.variable.parameter
        .))
    (parens
      (term
        .
        (identifier) @local.definition.variable.parameter
        .))
  ])

((let
  .
  (identifier) @_name
  (identifier) @local.definition.variable.parameter)
  (#not-any-of? @_name "error" "ok" "some"))

(where
  (fields
    (field
      (identifier)
      (identifier) @local.definition.variable.parameter)))

(for
  (identifier) @local.definition.variable)

(let
  .
  (identifier) @local.definition.variable
  (#set! local.scope "parent"))

((let
  .
  (identifier) @local.definition.function
  .
  [
    (anonymous)
    (braces)
    (hole)
    (identifier)
    (list)
    (parens)
  ])
  (#not-any-of? @local.definition.function "error" "ok" "some")
  (#set! local.scope "parent"))

(let
  "rec"
  .
  (identifier) @local.definition.function
  (#set! local.scope "parent"))

(declaration
  [
    (alternatives)
    (body)
  ]
  (where
    (fields
      [
        (field
          .
          (identifier) @local.definition.function)
        (field
          [
            (attributes)
            (doc_comment)
            (modifier)
          ]
          .
          (identifier) @local.definition.function)
      ]))
  (#set! local.scope "parent"))

; A field is seen by the ones under it
(structure
  (fields
    (field
      (identifier) @local.definition.variable.other.member
      (#set! local.scope "parent"))))
