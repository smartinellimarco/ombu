; From Helix (MPL-2.0).

(ident) @variable

; Types
(typeid) @type

(typeid
  (ident) @type)

((typeid
  (ident) @type.builtin)
  (#any-of? @type.builtin "bitstring" "bool" "nat"))

(type_def
  name: (ident) @type)

(decl_table
  name: (ident) @type)

[
  (process_get
    .
    (ident) @type)
  (process_item
    "insert"
    .
    (ident) @type)
]

; What is declared
[
  (decl_event
    name: (ident) @function)
  (decl_pred
    name: (ident) @function)
  (decl_process_macro
    name: (ident) @function)
  (function_def
    name: (ident) @function)
  (function_macro_def
    name: (ident) @function)
]

[
  (decl_const
    (ident) @constant)
  (decl_free
    (ident) @constant)
]

(typedecl
  (ident) @variable.parameter)

(name
  (ident) @variable.other.member)

(value
  (ident) @constant.builtin)

; Calls
[
  (gformat_function_call
    name: (ident) @function)
  (gterm_function_call
    name: (ident) @function)
  (process_function_call
    name: (ident) @function)
  (pterm_function_call
    name: (ident) @function)
  (term_function_call
    name: (ident) @function)
]

(process_item
  "event"
  .
  (ident) @function)

((gterm_function_call
  name: (ident) @function.builtin)
  (#any-of? @function.builtin "attacker" "mess"))

[
  (process_input
    "in" @function.builtin)
  (process_output
    "out" @function.builtin)
]

; Keywords
[
  "channel"
  "clauses"
  "const"
  "def"
  "equation"
  "event"
  "expand"
  "free"
  "fun"
  "letfun"
  "pred"
  "proba"
  "reduc"
  "table"
  "type"
] @keyword.storage.type

(process_item
  "event" @keyword)

[
  "axiom"
  "lemma"
  "noninterf"
  "nounif"
  "query"
  "restriction"
  "secret"
  "weaksecret"
] @keyword

[
  "elimtrue"
  "equivalence"
  "let"
  "param"
  "process"
  "proof"
  "public_vars"
  "set"
] @keyword

[
  "among"
  "forall"
  "foreach"
  "inj-event"
  "suchthat"
  "event"
  "not"
] @keyword.operator

[
  "choice"
  "get"
  "insert"
  "new"
  "noselect"
  "phase"
  "putbegin"
  "sync"
  "yield"
] @keyword

(decl_event
  "event" @keyword.storage.type)

(typeid
  "channel" @type.builtin)

(process_item
  "event" @keyword)

[
  "else"
  "if"
  "otherwise"
  "then"
] @keyword.control.conditional

[
  (process_get
    "in" @keyword)
  (process_let
    "in" @keyword)
]

[
  "fail"
  (process_final_item
    "0")
] @constant.builtin

[
  "false"
  "true"
] @constant.builtin.boolean

[
  (nounifoption)
  (option)
] @attribute

(process_final_item
  "0" @constant.builtin)

; Literals
(string) @string

[
  (int)
  (nat)
] @constant.numeric.integer

; Signs
[
  (infix)
  "!"
  "&&"
  "*"
  "+"
  "-"
  "->"
  "/"
  "<"
  "<-"
  "<->"
  "<-R"
  "<="
  "<=>"
  "<>"
  "="
  ">"
  ">="
  "@"
  "==>"
  "|"
  "||"
] @operator

[
  ","
  "."
  ":"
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

(comment) @comment.block
