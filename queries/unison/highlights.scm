; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (test_watch_expression)
  (watch_expression)
] @keyword.directive

(regular_identifier) @variable

((regular_identifier) @type.enum.variant
  (#match? @type.enum.variant "^[A-Z]"))

[
  (namespace)
  (path)
] @namespace

(namespace
  (regular_identifier) @namespace)

; What is applied: it comes first or after an operator, and something follows it
([
  (block_term
    .
    (path)?
    .
    (regular_identifier) @function
    .
    (_) @_next)
  (guard
    .
    (path)?
    .
    (regular_identifier) @function
    .
    (_) @_next)
  (tuple_or_parenthesized
    "("
    .
    (path)?
    .
    (regular_identifier) @function
    .
    (_) @_next)
]
  (#match? @function "^[^A-Z]")
  (#not-kind-eq? @_next "and" "operator" "or"))

([
  (block_term
    [
      (and)
      (operator)
      (or)
    ]
    .
    (path)?
    .
    (regular_identifier) @function
    .
    (_) @_next)
  (guard
    [
      (and)
      (operator)
      (or)
    ]
    .
    (path)?
    .
    (regular_identifier) @function
    .
    (_) @_next)
  (tuple_or_parenthesized
    [
      (and)
      (operator)
      (or)
    ]
    .
    (path)?
    .
    (regular_identifier) @function
    .
    (_) @_next)
]
  (#match? @function "^[^A-Z]")
  (#not-kind-eq? @_next "and" "operator" "or"))

(bang
  (regular_identifier) @function)

(literal_termlink
  (regular_identifier) @function)

; Definitions
(term_definition
  name: (regular_identifier) @variable)

(term_definition
  name: (regular_identifier) @function
  param: (_))

(term_definition
  (path)
  .
  (regular_identifier) @function
  param: (_))

(term_definition
  name: (regular_identifier) @function
  (block_term
    .
    (delay_block)
    .))

(term_definition
  name: (regular_identifier) @function
  (block_term
    .
    (match_expression_lambda)
    .))

(term_definition
  param: (regular_identifier) @variable.parameter)

(type_signature
  term_name: (regular_identifier) @variable)

(type_signature
  term_name: (regular_identifier) @function
  (term_type
    "->"))

(type_signature
  (path)
  .
  (regular_identifier) @function
  (term_type
    "->"))

(literal_function
  .
  (regular_identifier)+ @variable.parameter
  .
  "->")

; Types
((regular_identifier) @type
  (#has-ancestor? @type "ability_name"
    "constructor_argument" "constructor_return_type" "effect" "gadt" "literal_typelink" "record_field"
    "term_type" "type_name"))

((regular_identifier) @type.parameter
  (#match? @type.parameter "^[a-z]")
  (#has-ancestor? @type.parameter "constructor_argument"
    "constructor_return_type" "effect" "forall" "record_field" "term_type"))

(constructor
  type: (regular_identifier) @type)

((constructor
  type: (regular_identifier) @type.parameter)
  (#match? @type.parameter "^[a-z]"))

(type_declaration
  (regular_identifier) @type)

((type_declaration
  (regular_identifier) @type.parameter)
  (#match? @type.parameter "^[a-z]"))

(type_declaration
  [
    "="
    "|"
  ]
  .
  (regular_identifier) @type.enum.variant)

(data_constructor
  (regular_identifier) @type.enum.variant)

(type_argument) @type.parameter

(constructor
  (constructor_name) @function)

(record_field
  (field_name) @variable.other.member)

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

(blank_pattern) @variable.builtin

((regular_identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

[
  (built_in_hash)
  (hash_qualifier)
] @constant

(comment) @comment.line

(fold) @comment.block

(doc_block) @comment.block.documentation

; Keywords
[
  "let"
  "namespace"
] @keyword

[
  "do"
  "handle"
  "term"
  "signature"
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
  "then"
] @keyword.control.conditional

(match_expression
  "with" @keyword.control.conditional)

((guard) @keyword.control.conditional
  (#eq? @keyword.control.conditional "otherwise"))

(use_clause
  "use" @keyword.control.import)

[
  "@rewrite"
  "test>"
  "test.io>"
] @keyword.directive

; Signs
[
  (and)
  (concat)
  (cons)
  (operator)
  (or)
  (snoc)
] @operator

[
  "!"
  "'"
  "->"
  "="
  "==>"
  "@"
  "|"
] @operator

(effect_arrow) @operator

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
