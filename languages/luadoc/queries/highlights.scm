; From nvim-treesitter (Apache-2.0).

(tag_name) @keyword

[
  (attributes)
  (visibility)
] @keyword.storage.modifier

(diagnostic_mode) @keyword

(function_type
  "async" @keyword)

(diagnostic) @constant

"fun" @keyword.function

[
  "in"
  "keyof"
] @keyword.operator

; Names
(alias_annotation
  name: (type_name) @type)

(param_annotation
  name: (identifier) @variable.parameter)

(parameter
  name: (identifier) @variable.parameter)

(field_annotation
  name: (identifier) @variable.other.member)

(table_field
  name: (identifier) @variable.other.member)

[
  (cast_annotation
    name: (identifier) @variable)
  (return
    name: (identifier) @variable)
  (returns
    name: (identifier) @variable)
]

(operator_annotation
  name: (identifier) @function.builtin)

(language_annotation
  name: (identifier) @label)

"..." @variable.parameter

[
  (type_parameter
    "..." @operator)
  (variadic_type
    "..." @operator)
]

((identifier) @variable.builtin
  (#eq? @variable.builtin "self"))

; Types
(type_name) @type

((type_name) @type.builtin
  (#any-of? @type.builtin "any"
    "boolean" "cdata" "falsy" "function" "integer" "lightuserdata" "never" "nil" "number" "self"
    "string" "table" "thread" "true" "truly" "unknown" "userdata" "void"))

[
  (index
    name: (type_name) @type.parameter)
  (type_parameter
    name: (type_name) @type.parameter)
]

; Literals
(string) @string

(module_annotation
  name: (string) @namespace)

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean) @constant.builtin.boolean

(version) @constant.numeric.float

(reference) @markup.link.text

(url) @markup.link.url

(path) @string.special.path

; Signs
[
  "&"
  "+"
  "-"
  "="
  "?"
  "|"
  "|+"
  "|>"
] @operator

[
  ","
  ":"
  ";"
] @punctuation.delimiter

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

"`" @punctuation.special
