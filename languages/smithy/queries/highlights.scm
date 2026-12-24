; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @type

(shape_id_member
  (identifier) @variable.other.member)

[
  (field)
  (key_identifier)
  (operation_error_field)
  (operation_field)
] @variable.other.member

(operation_member
  (identifier) @variable.other.member)

(shape_member_elided
  (identifier) @variable.other.member)

(metadata_statement
  (identifier) @variable)

(enum_member
  (enum_field) @type.enum.variant)

(primitive) @keyword.storage.type

(namespace) @namespace

; @trait(…)
(trait_statement
  "@" @attribute
  (shape_id
    (root_shape_id
      (identifier) @attribute)))

; Keywords
[
  "enum"
  "intEnum"
  "list"
  "map"
  "operation"
  "resource"
  "service"
  "set"
  "structure"
  "union"
] @keyword.storage.type

[
  "apply"
  "for"
  "metadata"
  "with"
] @keyword

[
  "namespace"
  "use"
] @keyword.control.import

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

(member_index) @constant.numeric.integer

(literal_tag) @string.special

; Signs
[
  "-"
  ":="
  "="
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "#"
  "$"
] @punctuation.special

; $version: "2.0"
(control_var_name
  "$" @keyword.directive
  (control_key) @keyword.directive)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

(documentation_comment) @comment.line.documentation

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))
