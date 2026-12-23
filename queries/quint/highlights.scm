; From Helix (MPL-2.0).

(identifier) @variable

; Types
(type
  (qualified_identifier
    (identifier) @type))

((type
  (qualified_identifier
    (identifier) @type.builtin))
  (#any-of? @type.builtin "bool" "int" "str"))

(polymorphic_type
  (qualified_identifier
    (identifier) @type))

(type_alias
  (qualified_identifier
    (identifier) @type))

(type_alias
  (identifier) @type.parameter)

(variant_constructor
  (qualified_identifier
    (identifier) @type.enum.variant))

(match_case
  .
  (qualified_identifier
    (identifier) @type.enum.variant))

((match_case
  .
  (qualified_identifier
    (identifier) @variable.builtin))
  (#eq? @variable.builtin "_"))

(record_type
  (qualified_identifier
    (identifier) @variable.other.member))

; Modules
(module_definition
  (qualified_identifier
    (identifier) @namespace))

[
  (import
    (qualified_identifier
      (identifier) @namespace))
  (export
    (qualified_identifier
      (identifier) @namespace))
  (import_segment
    (qualified_identifier
      (identifier) @namespace))
]

; What is declared
(constant_declaration
  (qualified_identifier
    (identifier) @constant))

(assumption
  (qualified_identifier
    (identifier) @label))

(operator_definition
  name: (qualified_identifier
    (identifier) @variable))

(operator_definition
  name: (qualified_identifier
    (identifier) @function)
  arguments: (typed_argument_list))

(typed_argument_list
  (identifier) @variable.parameter)

(lambda_expr
  (identifier) @variable.parameter)

; The names of a record are at both sides of their values
(record_literal
  (qualified_identifier
    (identifier) @variable.other.member)
  .
  ":")

(record_literal
  "..."
  .
  (qualified_identifier
    (identifier) @variable))

; Calls
(operator_application
  operator: (qualified_identifier
    (identifier) @function
    .))

((operator_application
  operator: (qualified_identifier
    (identifier) @type.enum.variant))
  (#match? @type.enum.variant "^[A-Z]"))

((operator_application
  operator: (qualified_identifier
    (identifier) @function.builtin))
  (#any-of? @function.builtin "List" "Map" "Rec" "Set" "Tup"))

(ufcs_right_hand_side
  (operator_application
    operator: (qualified_identifier
      (identifier) @function.method
      .)))

(ufcs_right_hand_side
  (qualified_identifier
    (identifier) @variable.other.member))

; Literals
(well_known_set) @constant.builtin

(bool_literal) @constant.builtin.boolean

(int_literal) @constant.numeric.integer

(string) @string

(import
  (string) @string.special.path)

(escape_sequence) @constant.character.escape

; Keywords
[
  "action"
  "def"
  "run"
  "temporal"
] @keyword.function

[
  "assume"
  "const"
  "type"
  "val"
  "var"
] @keyword.storage.type

[
  "nondet"
  "pure"
] @keyword.storage.modifier

[
  "as"
  "export"
  "from"
  "import"
  "module"
] @keyword.control.import

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

[
  "all"
  "and"
  "any"
  "iff"
  "implies"
  "or"
] @keyword.operator

; Signs
[
  "!="
  "%"
  "'"
  "*"
  "+"
  "-"
  "->"
  "..."
  "/"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "^"
  "|"
] @operator

[
  ","
  "."
  ":"
  "::"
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

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))
