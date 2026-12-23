; From nvim-treesitter (Apache-2.0).

((comment) @comment.line
  (#match? @comment.line "^//"))

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

; Words
[
  "info"
  "returns"
  "syntax"
] @keyword

(importSpec
  [
    (importGroup
      "import" @keyword.control.import)
    (importLit
      "import" @keyword.control.import)
  ])

(importValue
  "as" @keyword.control.import)

[
  "interface"
  "map"
  "service"
  "struct"
  "type"
] @keyword.storage.type

[
  "@doc"
  "@handler"
  "@server"
] @attribute

(HTTPMETHOD) @keyword

; Types
(structNameId) @type

(referenceId
  (IDENT) @type)

(referenceId
  (IDENT) @namespace
  "."
  (IDENT))

(body
  (IDENT) @type)

(GOTYPE) @type.builtin

(serviceName) @type

(importValue
  (IDENT) @namespace)

; Names
(fieldName) @variable.other.member

(key) @variable.other.member

(handlerValue) @function

; Values
[
  (tag)
  (VALUE)
] @string

(importValue
  (VALUE) @string.special.path)

(docValue) @comment.block.documentation

(identValue
  (IDENT) @string)

(PATH) @string.special.path

(DYNAMIC_PATH
  (IDENT) @variable.parameter)

(NUMBER) @constant.numeric.integer

(DURATION) @constant.numeric.integer

; Signs
[
  "*"
  "="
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
