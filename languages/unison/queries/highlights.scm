; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(regular_identifier) @variable

((regular_identifier) @type.enum.variant
  (#match? @type.enum.variant "^[A-Z]"))

(path) @namespace

(namespace
  (regular_identifier) @namespace)

; What is applied
((function_application
  .
  (path)?
  .
  (regular_identifier) @function)
  (#match? @function "^[^A-Z]"))

(force
  (regular_identifier) @function)

(bang
  (regular_identifier) @function)

(infix_name
  (regular_identifier) @function)

(literal_termlink
  (regular_identifier) @function)

; Definitions
(term_definition
  .
  (path)?
  .
  (regular_identifier) @function
  param: (_))

(term_definition
  .
  (path)?
  .
  (regular_identifier) @function
  body: (block
    .
    [
      (delay_block)
      (delay_quote)
      (literal_function)
      (match_expression_lambda)
    ]
    .))

(term_definition
  name: (infix_name
    (regular_identifier) @function))

(term_definition
  param: (regular_identifier) @variable.parameter)

(type_signature
  .
  (path)?
  .
  (regular_identifier) @function
  (term_type
    [
      "->"
      (delayed)
    ]))

(literal_function
  (regular_identifier) @variable.parameter
  "->")

(literal_function
  "->"
  (regular_identifier) @variable)

((literal_function
  "->"
  (regular_identifier) @type.enum.variant)
  (#match? @type.enum.variant "^[A-Z]"))

; Types
((regular_identifier) @type
  (#has-ancestor? @type "ability_name"
    "data_constructor" "literal_typelink" "rewrite_type" "term_type" "type_name"))

((regular_identifier) @type.parameter
  (#match? @type.parameter "^[a-z]")
  (#has-ancestor? @type.parameter "data_constructor"
    "rewrite_type" "term_type"))

(forall
  (regular_identifier) @type.parameter)

(type_argument) @type.parameter

(data_constructor
  .
  (path)?
  .
  (regular_identifier) @type.enum.variant)

(constructor_name
  (regular_identifier) @function)

((constructor_name
  (regular_identifier) @type.enum.variant)
  (#match? @type.enum.variant "^[A-Z]"))

(field_name) @variable.other.member

(field_name
  [
    (path)
    (regular_identifier)
  ] @variable.other.member)

; Literals
[
  (int)
  (literal_byte)
  (literal_hex)
  (nat)
] @constant.numeric.integer

(float) @constant.numeric.float

(literal_boolean) @constant.builtin.boolean

(literal_char) @constant.character

(literal_text) @string

(unit) @constant.builtin

((regular_identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

[
  (built_in_hash)
  (guid)
  (hash_qualifier)
] @constant

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^[{]"))

(fold) @comment.block

(doc_block) @comment.block.documentation

; Keywords
[
  "do"
  "handle"
  "let"
  "namespace"
  "signature"
  "term"
  "termLink"
  "typeLink"
  "where"
  "with"
] @keyword

[
  "ability"
  "type"
] @keyword.storage.type

[
  "forall"
  "∀"
] @keyword

[
  "structural"
  "unique"
] @keyword.storage.modifier

[
  "case"
  "cases"
  "else"
  "if"
  "match"
  "otherwise"
  "then"
] @keyword.control.conditional

(match_expression
  "with" @keyword.control.conditional)

"use" @keyword.control.import

[
  "@rewrite"
  (watch_kind)
] @keyword.directive

(watch_expression
  ">" @keyword.directive)

; Signs
[
  (operator)
  "!"
  "'"
  "->"
  "="
  "==>"
  "@"
  "|"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(infix_name
  "`" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
