; From Helix (MPL-2.0).

; The attributes of a record, and of its name
(attributeType) @variable.other.member

(ldap_oid) @constant.numeric.integer

(options
  (identifier) @attribute)

(option) @attribute

[
  (distinguishedName)
  (string)
] @string

(attributeTypeAndValue
  (attributeType) @variable.other.member)

(value_spec) @string

(base64_string) @string.special

(url) @string.special.url

(pair) @constant.character.escape

; What a record says to do
[
  "add:"
  "changetype:"
  "delete:"
  "dn:"
  "newrdn:"
  "replace:"
] @keyword

[
  "add"
  "delete"
  "moddn"
  "modify"
  "modrdn"
] @constant.builtin

; Signs
[
  "="
  "+"
] @operator

[
  ","
  "-"
  ":"
  ";"
  "<"
] @punctuation.delimiter

(comment) @comment.line
