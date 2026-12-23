; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (bid)
  (id)
  (qid)
] @variable

; Types begin with a capital, and what is called is what comes first
((qid) @type
  (#match? @type "^([^.]+[.])*\\p{Lu}"))

((id) @type
  (#match? @type "^\\p{Lu}"))

((qid) @operator
  (#match? @operator "^[^\\p{L}\\p{N}_(){}'\"]+$"))

(function_name
  (atom
    (qid) @function))

((function
  (_
    .
    (atom
      (qid) @function) @_atom))
  (#has-parent? @_atom "lhs"))

; z + m = …
((function
  (_
    .
    (atom
      (qid) @variable) @_atom
    .
    (atom
      (qid) @function)))
  (#has-parent? @_atom "lhs")
  (#match? @function "^[^\\p{L}\\p{N}_(){}'\"]+$"))

(expr
  .
  (atom
    (qid) @function)
  .
  (atom))

((expr
  .
  (atom
    (qid) @variable)
  .
  (atom
    (qid) @_operator))
  (#match? @_operator "^[^\\p{L}\\p{N}_(){}'\"]+$"))

((expr
  .
  (atom
    (qid) @type)
  .
  (atom))
  (#match? @type "^([^.]+[.])*\\p{Lu}"))

; data, record
(data_name) @type

(record_name
  (qid) @type)

(data
  (function
    (lhs
      (function_name
        (atom
          (qid) @constructor)))))

(record_constructor
  (id) @constructor)

(field_name) @variable.other.member

[
  (PropN)
  (SetN)
  "Prop"
  "Set"
] @type.builtin

((qid) @type.builtin
  (#match? @type.builtin "^(Prop|Set)[₀-₉]+$"))

; Bindings
(typed_binding
  (atom
    (qid) @variable.parameter))

[
  (untyped_binding
    (atom
      (qid) @variable.parameter))
  (untyped_binding
    (bid) @variable.parameter)
]

; Modules
(module_name
  (qid) @namespace)

; Literals
(literal) @string

(integer) @constant.numeric.integer

((qid) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+$"))

((qid) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9]+[.][0-9]+$"))

((qid) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

; Keywords
[
  "codata"
  "data"
  "record"
  "syntax"
] @keyword.storage.type

[
  "abstract"
  "instance"
  "macro"
  "mutual"
  "overlap"
  "private"
  "public"
] @keyword.storage.modifier

[
  "hiding"
  "import"
  "module"
  "open"
  "renaming"
  "to"
  "using"
] @keyword.control.import

[
  "coinductive"
  "constructor"
  "do"
  "eta-equality"
  "field"
  "in"
  "inductive"
  "infix"
  "infixl"
  "infixr"
  "let"
  "no-eta-equality"
  "pattern"
  "postulate"
  "primitive"
  "quote"
  "quoteContext"
  "quoteGoal"
  "quoteTerm"
  "rewrite"
  "tactic"
  "unquote"
  "unquoteDecl"
  "unquoteDef"
  "variable"
  "where"
  "with"
] @keyword

[
  (catchall_pragma)
  (pragma)
] @keyword.directive

; Signs
[
  "-"
  "->"
  "="
  "@"
  "\\"
  "forall"
  "|"
  "λ"
  "→"
  "∀"
  ".."
  "..."
  "…"
] @operator

"_" @variable.builtin

[
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "("
  "(|"
  ")"
  "{"
  "{{"
  "|)"
  "}"
  "}}"
  "⦃"
  "⦄"
  "⦇"
  "⦈"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^[{]-"))
