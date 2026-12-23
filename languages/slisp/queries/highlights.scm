; From Helix (MPL-2.0).

(symbol) @variable

; What is declared
[
  (external_definition
    name: (symbol) @function)
  (function_definition
    name: (symbol) @function)
]

(macro_definition
  name: (symbol) @function.macro)

(val_definition
  name: (symbol) @constant)

[
  (parameters
    (symbol) @variable.parameter)
  (signature
    (symbol) @variable.parameter)
]

[
  (decons_stmt
    (symbol) @variable.parameter)
  (decons_item
    (symbol) @variable.parameter)
]

(let_bindings
  (decons_stmt
    (symbol) @variable))

(struct_type
  name: (symbol) @variable.other.member)

[
  (external_type)
  "struct"
  "out"
  "inout"
] @type.builtin

[
  (use_item_group
    .
    (symbol) @namespace)
  (use_module_global
    (symbol) @namespace)
]

[
  (external_scope
    library: (symbol) @namespace)
  (external_scope
    symbol: (symbol) @function)
]

; Calls
(apply_stmt
  .
  (symbol) @function)

((apply_stmt
  .
  (symbol) @operator)
  (#match? @operator "^([-+*/<>=]|<=|>=)$"))

; Keywords
[
  "def"
  "ext"
  "mac"
  "\\"
] @keyword.function

[
  "let"
  "val"
] @keyword.storage.type

"use" @keyword.control.import

"if" @keyword.control.conditional

"prog" @keyword

[
  "it"
  "nil"
  "T"
] @constant.builtin

((symbol) @constant.builtin
  (#eq? @constant.builtin "nil"))

((symbol) @constant.builtin.boolean
  (#eq? @constant.builtin.boolean "T"))

((symbol) @variable.builtin
  (#any-of? @variable.builtin "it" "self"))

(wildcard) @variable.builtin

(gensym) @variable.builtin

; Literals
(string) @string

[
  (external_definition
    docstring: (string) @comment.block.documentation)
  (function_definition
    docstring: (string) @comment.block.documentation)
  (lambda_stmt
    docstring: (string) @comment.block.documentation)
  (macro_definition
    docstring: (string) @comment.block.documentation)
]

(char) @constant.character

[
  (float)
  (number)
] @constant.numeric

; Signs
[
  (ampersand)
  (backquote)
  (quote)
  (tilde)
  (tilde_splice)
  (unquote)
  (unquote_splice)
] @operator

[
  (colon)
  (dot)
  "."
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(comment) @comment.line
