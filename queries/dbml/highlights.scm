(identifier) @variable

; Tables and what is of their kind
(qualified_name
  (identifier) @type
  .)

(qualified_name
  (identifier) @namespace
  .
  "."
  (identifier))

[
  (alias
    (identifier) @type)
  (partial_injection
    name: (identifier) @type)
  (table_partial_definition
    name: (identifier) @type)
]

(enum_definition
  name: (qualified_name
    (identifier) @type.enum
    .))

[
  (diagram_view_definition
    name: (identifier) @label)
  (dep_definition
    name: (identifier) @label)
  (note_definition
    name: (identifier) @label)
  (project_definition
    name: (identifier) @label)
  (ref_definition
    name: (identifier) @label)
  (table_group_definition
    name: (identifier) @label)
]

; Columns
(column_definition
  name: (identifier) @variable.other.member)

(column_type
  name: (identifier) @type.builtin)

(enum_value
  name: (identifier) @type.enum.variant)

[
  (column_list
    (identifier) @variable.other.member)
  (composite_index
    (identifier) @variable.other.member)
  (index_definition
    (identifier) @variable.other.member)
]

(ref_endpoint
  (identifier) @type)

(ref_endpoint
  (identifier) @variable.other.member
  .)

; Settings: [pk, note: '…']
(setting_name) @attribute

(property
  key: (identifier) @attribute)

(setting
  value: (qualified_name
    (identifier) @constant.builtin))

; Literals
(string) @string

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

(color) @constant.numeric

(expression) @markup.raw.inline

(wildcard) @operator

; Keywords
[
  "Enum"
  "Project"
  "Table"
  "TableGroup"
  "TablePartial"
] @keyword.storage.type

[
  "Dep"
  "DiagramView"
  "Metadata"
  "Note"
  "Notes"
  "Ref"
  "Schemas"
  "TableGroups"
  "Tables"
  "checks"
  "indexes"
  "records"
] @keyword

[
  (inline_dep
    "Dep" @attribute)
  (inline_ref
    "Ref" @attribute)
]

[
  "as"
  "from"
  "reuse"
  "use"
  (element_kind)
] @keyword.control.import

(alias
  "as" @keyword)

(use_statement
  path: (string) @string.special.path)

; Signs
[
  (arrow)
  (relation)
  "~"
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "[]"
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
