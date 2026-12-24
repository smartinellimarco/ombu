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

[
  (expr
    .
    (atom
      (qid) @function)
    .
    (atom))
  (expr
    [
      "->"
      "→"
    ]
    .
    (atom
      (qid) @function)
    .
    (atom))
  (with_expression
    .
    (atom
      (qid) @function)
    .
    (atom))
]

; f x + g y
((expr
  (atom
    (qid) @_operator)
  .
  (atom
    (qid) @function)
  .
  (atom))
  (#match? @_operator "^[^\\p{L}\\p{N}_(){}'\"]+$"))

; Its operator goes after it: `z + m`
((expr
  (atom
    (qid) @variable)
  .
  (atom
    (qid) @_operator))
  (#match? @_operator "^[^\\p{L}\\p{N}_(){}'\"]+$"))

((expr
  (atom
    (qid) @type))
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

(pattern
  "pattern"
  .
  (id) @constructor)

(syntax
  "syntax"
  .
  (id) @function)

(unquote_decl
  "data"
  .
  (id) @type
  "constructor"
  (id) @constructor)

(field_name) @variable.other.member

((qid) @type.builtin
  (#match? @type.builtin "^(Prop|S?Set)[0-9₀-₉]*$|^S?Setω[0-9₀-₉]*$"))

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
(string) @string

(char) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(goal) @special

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
  "interleaved"
  "macro"
  "mutual"
  "opaque"
  "overlap"
  "private"
  "public"
] @keyword.storage.modifier

[
  "as"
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
  "quoteTerm"
  "rewrite"
  "tactic"
  "unfolding"
  "unquote"
  "unquoteDecl"
  "unquoteDef"
  "variable"
  "where"
  "with"
] @keyword

(pragma) @keyword.directive

; Signs
[
  "->"
  "<-"
  "="
  "@"
  "\\"
  "forall"
  "|"
  "λ"
  "←"
  "→"
  "∀"
  ".."
  "..."
  "…"
] @operator

"_" @variable.builtin

(attribute
  [
    "@"
    (integer)
    (qid)
  ] @attribute)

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

(record_assignments
  "record" @keyword)
