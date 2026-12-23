; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Types
(type_identifier) @type

(type_definition) @type

(extend_type) @type

(enum_identifier) @type

[
  (primitive_type)
  "List"
  (void)
] @type.builtin

(const_value
  (void) @constant.builtin)

(generic_parameters
  (generic_identifier
    (custom_type
      (type_identifier) @type.parameter)))

(implicit_generic_parameters
  (generic_identifier
    (custom_type
      (type_identifier) @type.parameter)))

(custom_type
  (generics
    (generic_parameters
      (generic_identifier
        (custom_type
          (type_identifier) @type)))))

(union
  (type_identifier) @variable.other.member)

(group
  (type_identifier) @variable.other.member)

; Names
[
  (annotation_definition_identifier)
  (method_identifier)
] @function.method

[
  (field_identifier)
  (property)
] @variable.other.member

[
  (param_identifier)
  (return_identifier)
] @variable.parameter

[
  (const_identifier)
  (local_const)
] @constant

(enum_member) @type.enum.variant

[
  (annotation_identifier)
  (attribute)
  (_type_identifier)
] @attribute

"$" @attribute

(annotation_target) @constant.builtin

; The number of a member and the id of a file
[
  (field_version)
  (unique_id)
] @label

; Literals
[
  (block_text)
  (concatenated_string)
  (namespace)
  (string)
] @string

(import_path) @string.special.path

(escape_sequence) @constant.character.escape

[
  (data_hex)
  (data_string)
] @string.special

(number) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(comment) @comment.line

; Keywords
"extends" @keyword

[
  "annotation"
  "const"
  "enum"
  "group"
  "interface"
  "struct"
  "union"
] @keyword.storage.type

[
  "$import"
  "embed"
  "import"
  "using"
] @keyword.control.import

; Signs
[
  "*"
  "->"
  "="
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
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
