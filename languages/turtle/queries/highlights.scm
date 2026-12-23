; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; Names

(blank_node_label) @label

(blank_node_label
  "_:" @label)

(iri_reference) @string.special.url

(iri_reference
  _ @string.special.url)

(prefixed_name) @constant

(namespace) @namespace

(namespace
  ":" @punctuation.delimiter)

(predicate
  (prefixed_name) @variable.other.member)

; ex:alice a foaf:Person
(property
  (predicate
    "a")
  (object_list
    (prefixed_name) @type))

(rdf_literal
  datatype: (prefixed_name) @type)

; Literals

(string) @string

(echar) @constant.character.escape

(lang_tag) @attribute

(integer) @constant.numeric.integer

[
  (decimal)
  (double)
] @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

; Keywords

[
  "@base"
  "@prefix"
  "BASE"
  "PREFIX"
] @keyword.storage.type

"GRAPH" @keyword

"a" @keyword.operator

; Signs

"^^" @operator

[
  ","
  "."
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
  (anon)
] @punctuation.bracket
