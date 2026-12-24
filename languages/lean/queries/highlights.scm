(identifier) @variable

; What takes something is called
(application
  function: (identifier) @function)

(application
  function: (dot_identifier) @function)

(application
  function: (universes
    (identifier) @function))

(application
  function: (projection
    field: (identifier) @function.method))

((operator) @_pipe
  .
  [
    (dot_identifier) @function.method
    (application
      function: (dot_identifier) @function.method)
  ]
  (#eq? @_pipe "|>"))

(projection
  field: [
    (identifier)
    (number)
  ] @variable.other.member)

(application
  function: (projection
    field: (identifier) @function.method))

((identifier) @function.builtin
  (#any-of? @function.builtin
    "assert!" "dbg_trace" "decide" "default" "id" "inferInstance" "inferInstanceAs" "panic!" "println!" "pure"
    "reportIssue!" "unreachable!"))

; A name can be a whole path: its last part says what it is
((identifier) @type
  (#match? @type "^([^.]+[.])*[A-Z][^.]*$"))

((identifier) @type.builtin
  (#any-of? @type.builtin
    "Array" "BitVec" "Bool" "ByteArray" "Char" "Empty" "Except" "False" "Fin" "Float" "Float32" "IO" "ISize" "Int"
    "Int16" "Int32" "Int64" "Int8" "List" "Nat" "Option" "PEmpty" "PUnit" "Prod" "Prop" "Sigma" "Sort" "String"
    "Subtype" "Sum" "Task" "Thunk" "True" "Type" "UInt16" "UInt32" "UInt64" "UInt8" "USize" "Unit" "Vector" "ℂ" "ℕ"
    "ℚ" "ℝ" "ℤ"))

; `.a`, and the variants everybody writes
((dot_identifier) @type.enum.variant
  (#not-has-parent? @type.enum.variant "application"))

((term
  (operator) @_pipe
  .
  (dot_identifier) @function.method)
  (#eq? @_pipe "|>"))

((identifier) @type.enum.variant
  (#any-of? @type.enum.variant
    "And.intro" "Except.error" "Except.ok" "Exists.intro" "List.cons" "List.nil" "Nat.succ" "Nat.zero" "Option.none"
    "Option.some" "Or.inl" "Or.inr" "Sum.inl" "Sum.inr" "none" "some"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

; A pattern with arguments builds something, and so does the one of `induction a with`
(alternative
  (term
    (application
      function: [
        (identifier) @type.enum.variant
        (dot_identifier) @type.enum.variant
      ])))

(tactic
  (alternatives
    (alternative
      (term
        .
        (identifier) @type.enum.variant))))

; What a declaration names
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
  ]
  .
  [
    (identifier) @function
    (universes
      .
      (identifier) @function)
  ])

((declaration
  "instance"
  .
  (parens)
  .
  (identifier) @function))

[
  (structure
    [
      "class"
      "structure"
    ]
    .
    [
      (identifier) @type
      (universes
        .
        (identifier) @type)
    ])
  (inductive
    [
      "coinductive"
      "inductive"
    ]
    .
    [
      (identifier) @type
      (universes
        .
        (identifier) @type)
    ])
]

(structure
  constructor: (identifier) @constructor)

(constructor
  "|"
  .
  (identifier) @type.enum.variant)

; Before its `where` there is a value, so these are functions of their own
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
          (identifier) @function)
        (field
          [
            (attributes)
            (doc_comment)
            (modifier)
          ]
          .
          (identifier) @function)
      ])))

((let
  .
  (identifier) @function
  .
  [
    (anonymous)
    (braces)
    (hole)
    (identifier)
    (list)
    (parens)
  ])
  (#not-any-of? @function "error" "ok" "some"))

(let
  "rec"
  .
  (identifier) @function)

[
  (field
    .
    (identifier) @variable.other.member)
  (field
    [
      (attributes)
      (doc_comment)
      (modifier)
    ]
    .
    (identifier) @variable.other.member)
]

(where
  (fields
    [
      (field
        .
        (identifier) @function.method
        .
        [
          (anonymous)
          (hole)
          (identifier)
          (parens)
        ])
      (field
        [
          (attributes)
          (doc_comment)
          (modifier)
        ]
        .
        (identifier) @function.method
        .
        [
          (anonymous)
          (hole)
          (identifier)
          (parens)
        ])
    ]))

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
          (identifier) @function)
        (field
          [
            (attributes)
            (doc_comment)
            (modifier)
          ]
          .
          (identifier) @function)
      ])))

(computed_fields
  (fields
    [
      (field
        .
        (identifier) @function)
      (field
        [
          (attributes)
          (doc_comment)
          (modifier)
        ]
        .
        (identifier) @function)
    ]))

; `x y : A` are two fields
(structure
  (fields
    (field
      (identifier) @variable.other.member)))

; `{ a := b }` and `{ c with a := b }`
[
  (braces
    (term
      .
      (identifier) @variable.other.member
      .)
    .
    ":=")
  (updates
    (term
      .
      (identifier) @variable.other.member
      .)
    .
    ":=")
]

; `f (a := b)`
(parens
  (term
    .
    (identifier) @variable.parameter
    .)
  .
  ":=")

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
      (identifier) @variable.parameter
      (application
        (identifier) @variable.parameter)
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
        (identifier) @variable.parameter
        (application
          (identifier) @variable.parameter)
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
      (identifier) @type.parameter
      (application
        (identifier) @type.parameter)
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
  (identifier) @variable.parameter)

(fun
  (identifier) @variable.parameter)

(where
  (fields
    (field
      (identifier)
      (identifier) @variable.parameter)))

((let
  .
  (identifier) @_name
  (identifier) @variable.parameter)
  (#not-any-of? @_name "error" "ok" "some"))

(universes
  (term
    (identifier) @type.parameter))

(universes
  (term
    (application
      (identifier) @type.parameter)))

(application
  function: (identifier) @_sort
  argument: (identifier) @type.parameter
  (#any-of? @_sort "Sort" "Type"))

; Commands
(command
  name: [
    (command_name)
    (identifier)
  ] @keyword.directive)

((command
  name: (_) @keyword.storage.type
  [
    (term
      (identifier) @type.parameter)
    (term
      (application
        (identifier) @type.parameter))
  ])
  (#any-of? @keyword.storage.type "universe" "universes"))

((command
  name: (_) @keyword.storage.type)
  (#any-of? @keyword.storage.type "universe" "universes" "variable" "variables"))

((command
  name: (_) @keyword)
  (#any-of? @keyword "end" "mutual" "namespace" "section"))

((command
  name: (_) @keyword.control.import)
  (#any-of? @keyword.control.import "export" "import" "module" "open" "prelude"))

((command
  name: (_) @_name
  (term
    [
      (identifier) @namespace
      (application
        (identifier) @namespace)
    ]))
  (#any-of? @_name "end" "export" "import" "namespace" "open" "section"))

((command
  name: (_) @_name
  (term
    [
      (identifier) @keyword
      (application
        (identifier) @keyword)
    ]))
  (#any-of? @_name "import" "open")
  (#any-of? @keyword "all" "hiding" "renaming" "scoped"))

((with_option
  "open"
  (identifier) @namespace))

[
  ((command
    name: (_) @_name
    .
    (term
      [
        (identifier) @variable.other.member
        (application
          function: (identifier) @variable.other.member)
      ]))
    (#eq? @_name "set_option"))
  (with_option
    "set_option"
    .
    (identifier) @variable.other.member)
]

; `attribute [local simp, -b] a`
((command
  name: (_) @_name
  (term
    (application
      function: (list
        (term
          [
            (identifier) @attribute
            (application
              (identifier) @attribute)
          ])))))
  (#eq? @_name "attribute"))

((command
  name: (_) @_name
  (term
    (application
      function: (list
        (term
          (application
            function: (identifier) @keyword.storage.modifier))))))
  (#eq? @_name "attribute")
  (#any-of? @keyword.storage.modifier "local" "scoped"))

; `macro "a" x:term : tactic`
(command
  (type
    (term
      (identifier) @type)))

((command
  name: (_) @_name
  (term
    [
      (identifier) @type
      (application
        (identifier) @type)
    ]))
  (#any-of? @_name "declare_syntax_cat" "syntax"))

(derivation
  "deriving" @keyword
  "instance" @keyword
  "for" @keyword)

(deriving
  (term
    (identifier) @type))

(attribute
  name: (identifier) @attribute)

(attributes
  [
    "@["
    "]"
  ] @attribute)

[
  "local"
  "scoped"
] @keyword.storage.modifier

(modifier) @keyword.storage.modifier

(modifier
  (identifier) @namespace)

[
  "mut"
  "rec"
] @keyword.storage.modifier

; Tactics
(tactic
  name: [
    (command_name)
    (identifier)
  ] @function.builtin)

[
  (combined
    name: (identifier) @function.builtin)
  (first
    name: (identifier) @function.builtin)
]

; The ones that give names: `intro a b` calls nothing
((tactic
  name: (_) @_name
  (term
    (application
      function: (identifier) @variable)))
  (#any-of? @_name
    "choose" "clear" "clear_value" "ext" "ext1" "funext" "infer_param" "intro" "intros" "introv" "peel" "rename"
    "rename_i" "revert" "rintro" "subst" "subst_vars" "unfold"))

((tactic
  [
    "at"
    "with"
  ]
  .
  (term
    (application
      function: (identifier) @variable))))

; `induction a generalizing b`
((application
  function: (identifier) @variable
  argument: (identifier) @_generalizing)
  (#eq? @_generalizing "generalizing"))

((identifier) @keyword
  (#eq? @keyword "generalizing")
  (#has-parent? @keyword "application" "term"))

((tactic
  (term
    .
    [
      (identifier) @keyword
      (application
        function: (identifier) @keyword)
    ]))
  (#eq? @keyword "only"))

; Words
[
  "by"
  "calc"
  "decreasing_by"
  "deriving"
  "do"
  "extends"
  "from"
  "have"
  "have'"
  "haveI"
  "haveI'"
  "in"
  "show"
  "suffices"
  "termination_by"
  "using"
  "at"
  "where"
  "with"
] @keyword

(word) @keyword

(word
  "return" @keyword.control.return)

(word
  [
    "break"
    "continue"
  ] @keyword.control.repeat)

((word) @operator
  (#eq? @operator ".."))

[
  "bif"
  "else"
  "if"
  "match"
  "match_expr"
  "matches"
  "then"
  "unless"
] @keyword.control.conditional

(match
  "with" @keyword.control.conditional)

(unless
  "do" @keyword.control.conditional)

(for
  [
    "do"
    "for"
    "in"
  ] @keyword.control.repeat)

(while
  [
    "do"
    "while"
  ] @keyword.control.repeat)

(repeat
  "repeat" @keyword.control.repeat)

[
  "catch"
  "finally"
  "try"
] @keyword.control.exception

((identifier) @keyword.control.exception
  (#any-of? @keyword.control.exception "admit" "sorry" "throw" "throwError" "throwErrorAt"))

[
  "let"
  "let'"
  "letI"
  "letI'"
  "let_expr"
] @keyword.storage.type

[
  "abbrev"
  "axiom"
  "class"
  "coinductive"
  "inductive"
  "instance"
  "opaque"
  "structure"
] @keyword.storage.type

[
  "def"
  "example"
  "fun"
  "lemma"
  "theorem"
  "λ"
] @keyword.function

(with_option
  "open" @keyword.control.import)

(with_option
  "set_option" @keyword.directive)

; Literals
[
  (interpolated_string)
  (jsx)
  (string)
] @string

(character) @constant.character

(escape) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9_]+([.]|[eE])"))

(projection
  field: (number) @variable.other.member)

(name) @string.special.symbol

(hole) @variable.builtin

; Signs
[
  (operator)
  "↦"
  ":="
  "=>"
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
  "|"
] @punctuation.delimiter

(dot) @variable.builtin

(bullet
  [
    "."
    "·"
  ] @punctuation.special)

[
  "#["
  "("
  ")"
  ".{"
  "["
  "]"
  "{"
  "}"
  "‹"
  "›"
  "⁅"
  "⁆"
  "⌈"
  "⌉"
  "⌊"
  "⌋"
  "⟦"
  "⟧"
  "⟨"
  "⟩"
  "⟪"
  "⟫"
  "⟮"
  "⟯"
  "⦃"
  "⦄"
] @punctuation.bracket

(absolute
  "|" @punctuation.bracket)

(interpolation) @none

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

; Code in a macro
(quotation
  [
    "`("
    "`["
    "``("
    ")"
    "]"
  ] @punctuation.special)

(category) @type

((splice) @variable.parameter
  (#match? @variable.parameter "^[$]+[^(\\[$]"))

(token_name) @label

(splice
  [
    "$("
    "$["
    ")"
    "]"
  ] @punctuation.special)

(line_comment) @comment.line

(block_comment) @comment.block

[
  (doc_comment)
  (module_doc)
] @comment.block.documentation
