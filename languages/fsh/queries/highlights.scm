(name) @variable

; What is defined
[
  (code_system
    name: (name) @type)
  (extension
    name: (name) @type)
  (logical
    name: (name) @type)
  (profile
    name: (name) @type)
  (resource
    name: (name) @type)
  (value_set
    name: (name) @type)
]

[
  (invariant
    name: (name) @function)
  (rule_set
    name: (name) @function)
]

(alias
  name: (name) @namespace)

(mapping
  name: (name) @label)

(metadata
  [
    "InstanceOf"
    "Parent"
  ]
  (name) @type)

(metadata
  [
    "Id"
    "Source"
  ]
  (name) @label)

(metadata
  "Context"
  (name) @type)

; Rules
(path) @variable.other.member

(caret_path) @attribute

[
  (binding_rule
    (name) @type)
  (cardinality_rule
    (name) @type)
  (filter_rule
    (name) @type)
  (only_rule
    (name) @type)
  (reference
    (name) @type)
]

(obeys_rule
  (name) @function)

(insert_rule
  name: (name) @function)

; contains $ext named slice 0..1
(item
  (name) @variable.other.member)

(item
  .
  (name) @type
  .
  "named")

(filter
  property: (name) @variable.other.member)

(operator) @keyword.operator

(parameter) @variable.parameter

(argument) @string

((argument) @constant.numeric
  (#match? @constant.numeric "^-?[0-9.]+$"))

((name) @markup.link.url
  (#match? @markup.link.url "^(https?://|urn:)"))

; Codes: SCT#1234
(code
  system: (name) @namespace)

(code
  "#" @constant)

(code_value) @constant

(version) @constant.numeric

; Values
(boolean) @constant.builtin.boolean

(cardinality) @constant.numeric.integer

(date) @constant.numeric

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(unit) @string.special

(regex) @string.regexp

[
  (multiline_string)
  (string)
] @string

(escape_sequence) @constant.character.escape

; Words
[
  "Alias"
  "CodeSystem"
  "Extension"
  "Instance"
  "Invariant"
  "Logical"
  "Mapping"
  "Profile"
  "Resource"
  "RuleSet"
  "ValueSet"
] @keyword.storage.type

[
  "Characteristics"
  "Context"
  "Description"
  "Expression"
  "Id"
  "InstanceOf"
  "Parent"
  "Severity"
  "Source"
  "Target"
  "Title"
  "Usage"
  "XPath"
] @keyword

(reference
  [
    "Canonical"
    "CodeableReference"
    "Reference"
  ] @type.builtin)

[
  "codes"
  "contains"
  "contentReference"
  "exactly"
  "exclude"
  "from"
  "include"
  "named"
  "obeys"
  "only"
  "system"
  "valueset"
  "where"
] @keyword

"insert" @keyword.control.import

[
  "and"
  "or"
] @keyword.operator

[
  "example"
  "extensible"
  "preferred"
  "required"
] @constant.builtin

(flag) @keyword.storage.modifier

; Signs
"*" @punctuation.special

[
  "->"
  "="
] @operator

[
  ","
  ":"
  "|"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))
