(attribute_type) @variable.other.member

(option) @attribute

[
  (distinguished_name)
  (value)
] @string

((attribute
  value: (value) @constant.numeric.integer)
  (#match? @constant.numeric.integer "^-?[0-9]+$"))

((attribute
  value: (value) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "FALSE" "TRUE"))

; objectClass: person
((attribute
  name: (attribute_type) @_name
  value: (value) @type)
  (#match? @_name "^[oO]bject[cC]lass$"))

(base64) @string.special

(url) @string.special.url

(escape_sequence) @constant.character.escape

; What a record says to do
[
  "DN"
  "changeType"
  "changetype"
  "dn"
  "increment"
  "newRDN"
  "newSuperior"
  "newrdn"
  "newsuperior"
  "replace"
] @keyword

(modification
  operation: _ @keyword)

((attribute
  name: (attribute_type) @keyword)
  (#any-of? @keyword "control" "deleteoldrdn" "deleteOldRDN" "include" "version"))

(change_type
  type: _ @constant.builtin)

[
  "+"
  "="
] @operator

[
  ","
  "-"
  ":"
  "::"
  ":<"
  ";"
] @punctuation.delimiter

(comment) @comment.line
