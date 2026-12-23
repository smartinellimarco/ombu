; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(operator_identifier) @operator

; Types
(type_identifier) @type

(class_definition
  name: (identifier) @type)

(object_definition
  name: (identifier) @type)

(package_object
  name: (identifier) @type)

(trait_definition
  name: (identifier) @type)

(enum_definition
  name: (identifier) @type)

(full_enum_case
  name: (identifier) @type.enum.variant)

(simple_enum_case
  name: (identifier) @type.enum.variant)

(type_parameters
  name: (identifier) @type.parameter)

(covariant_type_parameter
  name: (identifier) @type.parameter)

(contravariant_type_parameter
  name: (identifier) @type.parameter)

((type_identifier) @type.builtin
  (#any-of? @type.builtin "Any"
    "AnyRef" "AnyVal" "Boolean" "Byte" "Char" "Double" "Float" "Int" "Long" "Nothing" "Null" "Short"
    "String" "Unit"))

; Packages
(package_identifier
  (identifier) @namespace)

((import_declaration
  path: (identifier) @namespace)
  (#match? @namespace "^[^A-Z]"))

((export_declaration
  path: (identifier) @namespace)
  (#match? @namespace "^[^A-Z]"))

((stable_identifier
  (identifier) @namespace)
  (#match? @namespace "^[^A-Z]"))

; Members and parameters
(field_expression
  field: (identifier) @variable.other.member)

(template_body
  (val_definition
    pattern: (identifier) @variable.other.member))

(template_body
  (var_definition
    pattern: (identifier) @variable.other.member))

(template_body
  (val_declaration
    name: (identifier) @variable.other.member))

(template_body
  (var_declaration
    name: (identifier) @variable.other.member))

(name_and_type
  name: (identifier) @variable.other.member)

((field_expression
  field: (identifier) @type)
  (#match? @type "^[A-Z]"))

(parameter
  name: (identifier) @variable.parameter)

(class_parameter
  name: (identifier) @variable.parameter)

(binding
  name: (identifier) @variable.parameter)

(lambda_expression
  parameters: (identifier) @variable.parameter)

(self_type
  (identifier) @variable.parameter)

((assignment_expression
  left: (identifier) @variable.parameter) @_argument
  (#has-parent? @_argument "arguments"))

; Functions
(function_definition
  name: [
    (identifier)
    (operator_identifier)
  ] @function)

(function_declaration
  name: [
    (identifier)
    (operator_identifier)
  ] @function)

(call_expression
  function: (identifier) @function)

(generic_function
  function: (identifier) @function)

(interpolated_string_expression
  interpolator: (identifier) @function)

(template_body
  (function_definition
    name: [
      (identifier)
      (operator_identifier)
    ] @function.method))

(template_body
  (function_declaration
    name: [
      (identifier)
      (operator_identifier)
    ] @function.method))

(enum_body
  (function_definition
    name: [
      (identifier)
      (operator_identifier)
    ] @function.method))

(extension_definition
  (function_definition
    name: [
      (identifier)
      (operator_identifier)
    ] @function.method))

(call_expression
  function: (field_expression
    field: [
      (identifier)
      (operator_identifier)
    ] @function.method))

(generic_function
  function: (field_expression
    field: (identifier) @function.method))

(infix_expression
  operator: (identifier) @function.method)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "assert" "assume" "ensuring" "print" "printf" "println" "require"))

((call_expression
  function: (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(instance_expression
  [
    (type_identifier) @constructor
    (generic_type
      type: (type_identifier) @constructor)
    (applied_constructor_type
      (type_identifier) @constructor)
  ])

(annotation
  "@" @attribute
  name: (_) @attribute)

((identifier) @variable.builtin
  (#any-of? @variable.builtin "super" "this"))

; Literals
[
  (interpolated_string_expression)
  (string)
  (xml_cdata)
  (xml_string)
] @string

(interpolation) @none

(escape_sequence) @constant.character.escape

(character_literal) @constant.character

(integer_literal) @constant.numeric.integer

(floating_point_literal) @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

[
  (null_literal)
  (unit)
] @constant.builtin

[
  (namespace_wildcard)
  (wildcard)
] @variable.builtin

[
  (comment)
  (xml_comment)
] @comment.line

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

(using_directive) @keyword.directive

(using_directive_value) @string

; XML
(xml_name) @tag

(xml_attribute
  key: (xml_name) @attribute)

(xml_processing_instruction) @keyword.directive

; Keywords
[
  "as"
  "derives"
  "extends"
  "forSome"
  "given"
  "macro"
  "uses"
  "using"
  "with"
  (end_marker)
] @keyword

[
  "class"
  "enum"
  "extension"
  "object"
  "package"
  "trait"
  "type"
  "val"
  "var"
] @keyword.storage.type

[
  "abstract"
  "final"
  "implicit"
  "lazy"
  "override"
  "private"
  "protected"
  "sealed"
  (consume_modifier)
  (erased_modifier)
  (infix_modifier)
  (inline_modifier)
  (into_modifier)
  (opaque_modifier)
  (open_modifier)
  (tracked_modifier)
  (transparent_modifier)
  (update_modifier)
] @keyword.storage.modifier

"def" @keyword.function

"new" @keyword.operator

"return" @keyword.control.return

[
  "export"
  "import"
] @keyword.control.import

[
  "case"
  "else"
  "if"
  "match"
  "then"
] @keyword.control.conditional

[
  "do"
  "for"
  "while"
  "yield"
] @keyword.control.repeat

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

(enum_case_definitions
  "case" @keyword.storage.type)

(capture_ref
  [
    "cap"
    "except"
    "only"
    "rd"
  ] @keyword)

; Signs
[
  "!"
  "#"
  "*"
  "+"
  "-"
  "->"
  "<%"
  "<-"
  "<:"
  "="
  "=>"
  "=>>"
  ">:"
  "?->"
  "?=>"
  "@"
  "^"
  "|"
  "~"
  "←"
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

(annotation
  "@" @attribute)

(interpolation
  [
    "$"
    "{"
    "}"
  ] @punctuation.special)

(xml_element
  [
    "/>"
    "<"
    "</"
    ">"
  ] @punctuation.bracket)

(xml_pattern
  [
    "/>"
    "<"
    "</"
    ">"
  ] @punctuation.bracket)

(quote_expression
  "'" @punctuation.special)

(splice_expression
  [
    "$"
    "${"
  ] @punctuation.special)
