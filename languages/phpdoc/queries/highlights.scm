; From nvim-treesitter (Apache-2.0).

(tag_name) @keyword

; Types
[
  (named_type)
  (type_name)
] @type

((named_type) @type.builtin
  (#any-of? @type.builtin "array"
    "array-key" "bool" "boolean" "callable" "callable-array" "callable-object" "callable-string"
    "class-string" "double" "empty" "enum-string" "false" "float" "int" "int-mask" "int-mask-of"
    "integer" "interface-string" "iterable" "key-of" "list" "literal-int" "literal-string"
    "lowercase-string" "mixed" "negative-int" "never" "never-return" "never-returns" "no-return"
    "non-empty-array" "non-empty-list" "non-empty-lowercase-string" "non-empty-string"
    "non-empty-uppercase-string" "non-falsy-string" "non-negative-int" "non-positive-int" "non-zero-int"
    "null" "number" "numeric" "numeric-string" "object" "open-resource" "parent" "positive-int"
    "pure-callable" "pure-Closure" "resource" "scalar" "self" "static" "string" "trait-string" "true"
    "truthy-string" "uppercase-string" "value-of" "void"))

; int<0, max>
((generic_type
  (named_type) @constant.builtin)
  (#any-of? @constant.builtin "max" "min"))

(type_parameter) @type.parameter

(constant_type
  (name) @constant)

; Names
(variable_name) @variable

((tag
  (tag_name) @_tag
  (variable_name) @variable.parameter)
  (#match? @_tag "param(-out)?$"))

((tag
  (tag_name) @_tag
  (variable_name) @variable.other.member)
  (#match? @_tag "property(-read|-write)?$"))

(parameter
  (variable_name) @variable.parameter)

((variable_name) @variable.builtin
  (#eq? @variable.builtin "$this"))

(tag
  (name) @function.method)

(tag
  "->"
  .
  (name) @variable.other.member)

(tag
  "->"
  .
  (name) @function.method
  .
  "(")

(reference
  .
  (name) @function)

(reference
  [
    "->"
    "::"
  ]
  .
  [
    (name)
    (variable_name)
  ] @variable.other.member)

((reference
  "::"
  .
  (name) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

(reference
  [
    "->"
    "::"
  ]
  .
  (name) @function.method
  .
  "(")

(shape_element
  key: (name) @variable.other.member)

; What Doctrine reads: @ORM\Column(type="string")
(annotation
  (tag_name) @attribute)

(argument
  (name) @variable.parameter)

(array_element
  (name) @variable.other.member)

; Words
[
  "as"
  "contravariant"
  "covariant"
  "from"
  "is"
  "not"
  "of"
  "super"
] @keyword.operator

"static" @keyword.storage.modifier

; Literals
(string) @string

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(default_value) @constant

(version) @constant.numeric.float

(uri) @markup.link.url

(inline_tag
  [
    (reference)
    (uri)
  ]
  (text) @markup.link.text)

(email_address) @string.special.url

(author_name) @string

; Signs
[
  "!"
  "!="
  "&"
  "*"
  "..."
  "="
  "?"
  "|"
] @operator

[
  ","
  "->"
  ":"
  "::"
] @punctuation.delimiter

(conditional_type
  ":" @operator)

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
