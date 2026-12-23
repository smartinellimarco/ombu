; From Helix (MPL-2.0).

(identifier) @variable

; Projects and packages
[
  (project_declaration
    name: (name
      (identifier) @namespace))
  (project_declaration
    endname: (name
      (identifier) @namespace))
]

[
  (package_declaration
    name: (identifier) @namespace)
  (package_declaration
    endname: (identifier) @namespace)
]

[
  (package_declaration
    basename: (name
      (identifier) @namespace))
  (package_declaration
    origname: (name
      (identifier) @namespace))
]

(variable_reference
  (name
    (identifier) @namespace)
  "'")

; What they set
(attribute_declaration
  name: (identifier) @variable.other.member)

(attribute_reference
  .
  (identifier) @variable.other.member)

(typed_string_declaration
  name: (identifier) @type)

(variable_declaration
  type: (name
    (identifier) @type))

(variable_declaration
  name: (identifier) @variable)

(builtin_function_call
  name: _ @function.builtin)

; Literals
(string_literal) @string

(with_declaration
  (string_literal) @string.special.path)

(project_declaration
  "extends"
  .
  (string_literal) @string.special.path)

(numeric_literal) @constant.numeric.integer

; Keywords
[
  "package"
  "project"
  "type"
] @keyword.storage.type

[
  (project_qualifier)
  "abstract"
  "limited"
] @keyword.storage.modifier

"with" @keyword.control.import

[
  "at"
  "end"
  "extends"
  "for"
  "is"
  "renames"
  "use"
  (empty_declaration)
] @keyword

[
  "case"
  "others"
  "when"
] @keyword.control.conditional

(case_construction
  [
    "end"
    "is"
  ] @keyword.control.conditional)

; Signs
[
  "&"
  "'"
  ":="
  "=>"
  "|"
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
] @punctuation.bracket

(comment) @comment.line
