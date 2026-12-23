; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(id) @variable

((id) @namespace
  (#eq? @namespace "std"))

(string) @string

(escape_sequence) @constant.character.escape

; Fields, and the ones that are functions
(fieldname
  (id) @variable.other.member)

(fieldname
  (string) @variable.other.member)

[
  (fieldaccess
    last: (id) @variable.other.member)
  (fieldaccess_super
    (id) @variable.other.member)
]

(field
  function: (fieldname
    [
      (id)
      (string)
    ] @function))

(bind
  function: (id) @function)

(bind
  !function
  .
  (id) @function
  .
  (anonymous_function))

(functioncall
  .
  (id) @function)

[
  (functioncall
    .
    (fieldaccess
      last: (id) @function.method))
  (functioncall
    .
    (fieldaccess_super
      (id) @function.method))
]

(functioncall
  .
  (fieldaccess
    .
    (id) @_std
    last: (id) @function.builtin)
  (#eq? @_std "std"))

[
  (param
    identifier: (id) @variable.parameter)
  (named_argument
    .
    (id) @variable.parameter)
]

[
  (dollar)
  (self)
  (super)
] @variable.builtin

[
  (import
    (string) @string.special.path)
  (importstr
    (string) @string.special.path)
]

(number) @constant.numeric

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

; Keywords
(local) @keyword.storage.type

"function" @keyword.function

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

"for" @keyword.control.repeat

(forspec
  "in" @keyword.control.repeat)

[
  "assert"
  "error"
] @keyword.control.exception

[
  "import"
  "importstr"
] @keyword.control.import

(tailstrict) @keyword.storage.modifier

; Signs
[
  (additive)
  (and)
  (bitand)
  (bitor)
  (bitshift)
  (bitxor)
  (comparison)
  (equality)
  (multiplicative)
  (or)
  (unaryop)
  "="
] @operator

((comparison) @keyword.operator
  (#eq? @keyword.operator "in"))

(field
  "+" @operator)

[
  ","
  "."
  ":"
  "::"
  ":::"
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

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
