(name) @variable

((name) @variable.builtin
  (#eq? @variable.builtin "_"))

; T and F
((name) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "F" "T"))

(application
  function: [
    (name)
    (qualified_name
      name: (_))
  ] @function)

(application
  function: (qualified_name
    name: (_) @function))

(field) @variable.other.member

((name) @variable.parameter
  (#has-parent? @variable.parameter parameters))

(paren
  (name) @variable.parameter
  (#has-ancestor? @variable.parameter parameters))

((name) @variable
  (#has-ancestor? @variable restriction))

(theory) @namespace

(sign_name) @function

(type_variable) @type.parameter

(type_name) @type

((type_name) @type.builtin
  (#any-of? @type.builtin "bool" "char" "ind" "int" "itself" "list" "num" "option" "real" "string" "unit" "word"))

; Greek letters are variables of types
((type_name) @type.parameter
  (#match? @type.parameter "^[α-ω]$"))

(qualified_type
  name: (_) @type)

(label) @label

(antiquotation
  "^" @punctuation.special)

(antiquotation
  (name) @variable)

(code
  [
    "("
    ")"
  ] @punctuation.special)

; Literals
(number) @constant.numeric

(string) @string

(character) @constant.character

(escape) @constant.character.escape

(comment) @comment.block

; Keywords
[
  "and"
  "do"
  "in"
  "let"
  "od"
  "updated_by"
  "with"
] @keyword

[
  "case"
  "else"
  "if"
  "of"
  "then"
] @keyword.control.conditional

(word_operator) @keyword.operator

; Signs
(operator) @operator

((operator) @constant.builtin
  (#any-of? @constant.builtin "∅" "⊤" "⊥"))

"|" @operator

(binder
  sign: (operator) @keyword.operator)

(binder
  "." @punctuation.delimiter)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(restriction
  [
    "::"
    "∈"
  ] @operator)

[
  "("
  ")"
  "<|"
  "["
  "]"
  "{"
  "|>"
  "}"
  "⟦"
  "⟧"
  "⟨"
  "⟩"
  "⦃"
  "⦄"
  "⦇"
  "⦈"
  "❲"
  "❳"
] @punctuation.bracket
