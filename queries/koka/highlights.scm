; From Helix (MPL-2.0).

(varid) @variable

; Modules and types
(modulepath) @namespace

(typecon
  [
    (varid)
    (qvarid)
  ] @type)

((typecon
  (varid) @type.builtin)
  (#any-of? @type.builtin "bool"
    "char" "console" "div" "exn" "float64" "int" "int32" "int64" "io" "list" "maybe" "ndet" "pure"
    "ssize_t" "string" "total" "vector" "void"))

(tbinder
  (varid) @type.parameter)

(typeid
  (varid) @type)

(typedecl
  "effect"
  (varid) @type)

[
  (conid)
  (qconid)
] @type.enum.variant

((conid) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "False" "True"))

; Parameters
(paramid
  (identifier
    (varid) @variable.parameter))

(pparameter
  (pattern
    (identifier
      (varid) @variable.parameter)))

(pparameter
  (qimplicit) @variable.parameter)

(argument
  [
    (identifier)
    (qimplicit)
  ] @variable.parameter
  "="
  (expr))

(sconparams
  (parameter
    (paramid
      (identifier
        (varid) @variable.other.member))))

(conparams
  (parameters
    (parameter
      (paramid
        (identifier
          (varid) @variable.other.member)))))

(wildcard) @variable.builtin

; Functions
(fundecl
  (identifier) @function)

(puredecl
  (qidentifier) @function)

(puredecl
  (binder
    (qidentifier) @constant))

(externdecl
  (qidentifier) @function)

(opclause
  (qidentifier) @function)

(operation
  (identifier) @function)

(opexpr
  (atom
    (name) @function)
  .
  [
    call: "("
    (arguments)?
    ")"
    trailing_lambda: [
      (block)
      (fnexpr)
    ]
  ])

(opexpr
  (atom)
  (name) @function.method)

(ntlexpr
  (atom
    (name) @function)
  .
  ("("
    (arguments)?
    ")"))

(ntlexpr
  (atom)
  (name) @function.method)

((name
  (conid)) @type.enum.variant)

; Literals
(string) @string

(char) @constant.character

(escape) @constant.character.escape

(float) @constant.numeric.float

(int) @constant.numeric.integer

(linecomment) @comment.line

(blockcomment) @comment.block

((blockcomment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*]"))

; Keywords
[
  "as"
  "forall"
  "handle"
  "handler"
  "in"
  "infix"
  "infixl"
  "infixr"
  "mask"
  "some"
  "with"
  (behindmod)
  (externtarget)
] @keyword

[
  "finally"
  "initially"
] @function.builtin

[
  "alias"
  "effect"
  "module"
  "struct"
  "type"
  "val"
  "var"
] @keyword.storage.type

[
  "abstract"
  "extern"
  "final"
  "named"
  (controlmod)
  (effectmod)
  (externinline)
  (fipmod)
  (inlinemod)
  (override)
  (pub)
  (structmod)
  (tailmod)
  (typemod)
] @keyword.storage.modifier

[
  "ctl"
  "fn"
  "fun"
] @keyword.function

(con) @keyword

(constructor
  "lazy" @keyword.storage.modifier)

(matchexpr
  "lazy" @keyword.storage.modifier)

[
  "elif"
  "else"
  "if"
  "match"
  "then"
] @keyword.control.conditional

"import" @keyword.control.import

"return" @keyword.control.return

; Signs
[
  "!"
  "->"
  ":="
  "<-"
  "="
  "~"
  (idop)
  (op)
  (qidop)
] @operator

(borrow) @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "<"
  ">"
] @punctuation.bracket

(matchrule
  "|" @operator)

(tatomic
  "|" @operator)
