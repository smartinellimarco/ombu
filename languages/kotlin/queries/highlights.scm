; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (interpolated_identifier)
  (simple_identifier)
] @variable

((simple_identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin "Any"
    "Array" "Boolean" "BooleanArray" "Byte" "ByteArray" "Char" "CharArray" "Double" "DoubleArray" "Float"
    "FloatArray" "Int" "IntArray" "List" "Long" "LongArray" "Map" "MutableList" "MutableMap" "MutableSet"
    "Nothing" "Set" "Short" "ShortArray" "String" "UByte" "UByteArray" "UInt" "UIntArray" "ULong"
    "ULongArray" "UShort" "UShortArray" "Unit"))

(type_parameter
  (type_identifier) @type.parameter)

((navigation_expression
  .
  (simple_identifier) @type)
  (#match? @type "^[A-Z][a-z]"))

((callable_reference
  .
  (simple_identifier) @type)
  (#match? @type "^[A-Z]"))

(enum_entry
  (simple_identifier) @type.enum.variant)

; Packages and imports
(package_header
  (identifier
    (simple_identifier) @namespace))

(import_header
  (identifier
    (simple_identifier) @namespace))

((import_header
  (identifier
    (simple_identifier) @type
    .))
  (#match? @type "^[A-Z]"))

((import_header
  (identifier
    (simple_identifier) @function
    .))
  (#match? @function "^[a-z]"))

(import_alias
  (type_identifier) @type)

((import_alias
  (type_identifier) @function)
  (#match? @function "^[a-z]"))

(wildcard_import) @operator

; Members and parameters
(navigation_suffix
  (simple_identifier) @variable.other.member)

(class_body
  (property_declaration
    (variable_declaration
      (simple_identifier) @variable.other.member)))

(property_declaration
  receiver: (receiver_type)
  (variable_declaration
    (simple_identifier) @variable.other.member))

(class_parameter
  (simple_identifier) @variable.other.member)

((navigation_suffix
  (simple_identifier) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((class_body
  (property_declaration
    (variable_declaration
      (simple_identifier) @constant)))
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((navigation_suffix
  (simple_identifier) @type)
  (#match? @type "^[A-Z][a-z]"))

(parameter
  (simple_identifier) @variable.parameter)

(parameter_with_optional_type
  (simple_identifier) @variable.parameter)

(lambda_parameters
  (variable_declaration
    (simple_identifier) @variable.parameter))

(lambda_parameters
  (multi_variable_declaration
    (variable_declaration
      (simple_identifier) @variable.parameter)))

(catch_block
  (simple_identifier) @variable.parameter)

(value_argument
  .
  (simple_identifier) @variable.parameter
  .
  "=")

; Functions
(function_declaration
  (simple_identifier) @function)

(class_body
  (function_declaration
    (simple_identifier) @function.method))

(function_declaration
  receiver: (receiver_type)
  (simple_identifier) @function.method)

(call_expression
  .
  (simple_identifier) @function)

((call_expression
  .
  (simple_identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

(call_expression
  .
  (navigation_expression
    (navigation_suffix
      (simple_identifier) @function.method)
    .))

(infix_expression
  .
  (_)
  .
  (simple_identifier) @function.method)

(callable_reference
  "::"
  (simple_identifier) @function)

((call_expression
  .
  (simple_identifier) @function.builtin)
  (#any-of? @function.builtin "arrayOf"
    "arrayOfNulls" "assert" "booleanArrayOf" "byteArrayOf" "charArrayOf" "check" "checkNotNull"
    "doubleArrayOf" "emptyArray" "emptyList" "emptyMap" "emptySet" "enumValueOf" "enumValues" "error"
    "floatArrayOf" "intArrayOf" "lazy" "lazyOf" "listOf" "longArrayOf" "mapOf" "mutableListOf"
    "mutableMapOf" "mutableSetOf" "print" "println" "repeat" "require" "requireNotNull" "run" "runCatching"
    "setOf" "shortArrayOf" "synchronized" "TODO" "ubyteArrayOf" "uintArrayOf" "ulongArrayOf"
    "ushortArrayOf" "with"))

(constructor_invocation
  (user_type
    (type_identifier) @constructor))

(getter
  "get" @keyword.function)

(setter
  "set" @keyword.function)

(annotation
  [
    "@"
    (use_site_target)
  ] @attribute)

(annotation
  (user_type
    (type_identifier) @attribute))

(annotation
  (constructor_invocation
    (user_type
      (type_identifier) @attribute)))

(file_annotation
  [
    "@"
    "file"
    ":"
  ] @attribute)

(file_annotation
  (user_type
    (type_identifier) @attribute))

(file_annotation
  (constructor_invocation
    (user_type
      (type_identifier) @attribute)))

((simple_identifier) @variable.builtin
  (#any-of? @variable.builtin "field" "it"))

((interpolated_identifier) @variable.builtin
  (#any-of? @variable.builtin "it" "this"))

[
  (super_expression)
  (this_expression)
] @variable.builtin

(constructor_delegation_call
  [
    "super"
    "this"
  ] @variable.builtin)

(use_site_target) @attribute

(label) @label

; Literals
(string_literal) @string

(character_literal) @constant.character

(character_escape_seq) @constant.character.escape

(interpolated_expression) @none

(string_literal
  [
    (interpolation_expression_end)
    (interpolation_expression_start)
    (interpolation_identifier_start)
  ] @punctuation.special)

(real_literal) @constant.numeric.float

[
  (bin_literal)
  (hex_literal)
  (integer_literal)
  (long_literal)
  (unsigned_literal)
] @constant.numeric.integer

(boolean_literal) @constant.builtin.boolean

(null_literal) @constant.builtin

(line_comment) @comment.line

(multiline_comment) @comment.block

((multiline_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

(shebang_line) @keyword.directive

; Keywords
[
  "by"
  "constructor"
  "dynamic"
  "init"
  "where"
] @keyword

[
  "class"
  "enum"
  "interface"
  "object"
  "package"
  "typealias"
  "val"
  "var"
] @keyword.storage.type

[
  "companion"
  "context"
  "suspend"
  (class_modifier)
  (function_modifier)
  (inheritance_modifier)
  (member_modifier)
  (parameter_modifier)
  (platform_modifier)
  (property_modifier)
  (reification_modifier)
  (variance_modifier)
  (visibility_modifier)
] @keyword.storage.modifier

"fun" @keyword.function

[
  "as"
  "as?"
  "in"
  "is"
] @keyword.operator

[
  "return"
  "return@"
] @keyword.control.return

[
  "else"
  "if"
  "when"
] @keyword.control.conditional

[
  "break"
  "break@"
  "continue"
  "continue@"
  "do"
  "for"
  "while"
] @keyword.control.repeat

(for_statement
  "in" @keyword.control.repeat)

(range_test
  "in" @keyword.operator)

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

"import" @keyword.control.import

; Signs
[
  "!!"
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&&"
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".."
  "..<"
  "/"
  "/="
  "<"
  "<="
  "="
  "=="
  "==="
  ">"
  ">="
  "?:"
  "||"
] @operator

(nullable_type
  (quest) @operator)

(callable_reference
  (quest) @operator)

[
  ","
  "."
  ":"
  "::"
  ";"
  "?."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)
