; From Helix (MPL-2.0).

[
  (lowercase_identifier)
  (dot_lowercase_identifier)
  (package_statement_identifier)
] @variable

(package_identifier) @namespace

; Types
[
  (dot_uppercase_identifier)
  (qualified_type_identifier)
  (uppercase_identifier)
] @type

(identifier
  (uppercase_identifier) @type)

(enum_definition
  (identifier
    (uppercase_identifier) @type))

((qualified_type_identifier
  (identifier
    (uppercase_identifier) @type.builtin))
  (#any-of? @type.builtin "Array"
    "ArrayView" "BigInt" "Bool" "Byte" "Bytes" "BytesView" "Char" "Double" "FixedArray" "Float" "Int"
    "Int16" "Int64" "Iter" "Json" "Map" "Option" "ReadOnlyArray" "Ref" "Result" "Self" "Set" "String"
    "StringView" "UInt" "UInt16" "UInt64" "Unit"))

(type_identifier
  (identifier
    (uppercase_identifier) @type.parameter))

(enum_constructor
  (uppercase_identifier) @type.enum.variant)

[
  (constructor_expression
    (uppercase_identifier) @type.enum.variant)
  (constructor_expression
    (dot_uppercase_identifier) @type.enum.variant)
]

(const_definition
  (uppercase_identifier) @constant)

((constructor_expression
  [
    (uppercase_identifier)
    (dot_uppercase_identifier)
  ] @constant)
  (#match? @constant "^[.]?[A-Z][A-Z\\d_]+$"))

; Functions
(function_definition
  (function_identifier
    (lowercase_identifier) @function))

(function_definition
  (function_identifier
    (type_name)
    (lowercase_identifier) @function.method))

[
  (impl_definition
    (function_identifier
      (lowercase_identifier) @function.method))
  (trait_method_declaration
    (function_identifier
      (lowercase_identifier) @function.method))
]

[
  (function_alias_target
    (lowercase_identifier) @function)
  (function_alias_targets
    (lowercase_identifier) @function)
  (function_alias_targets
    (dot_lowercase_identifier) @function)
  (struct_constructor_declaration
    (lowercase_identifier) @constructor)
]

[
  (apply_expression
    (qualified_identifier
      (lowercase_identifier) @function))
  (apply_expression
    (qualified_identifier
      (dot_lowercase_identifier) @function))
]

[
  (dot_apply_expression
    (dot_identifier
      (dot_lowercase_identifier) @function.method))
  (dot_dot_apply_expression
    (dot_dot_identifier) @function.method)
  (method_expression
    (lowercase_identifier) @function.method)
]

(package_apply_statement
  name: (package_statement_identifier) @function)

; Parameters
[
  (positional_parameter
    (lowercase_identifier) @variable.parameter)
  (labelled_parameter
    (label
      (lowercase_identifier) @variable.parameter))
  (optional_parameter
    (optional_label
      (lowercase_identifier) @variable.parameter))
  (optional_parameter_with_default
    (_
      (lowercase_identifier) @variable.parameter))
]

(labelled_argument
  .
  (lowercase_identifier) @variable.parameter)

(package_argument
  label: (_) @variable.parameter)

; Fields
(accessor
  (dot_identifier
    (dot_lowercase_identifier) @variable.other.member))

(struct_field_declaration
  (lowercase_identifier) @variable.other.member)

[
  (struct_field_expression
    (labeled_expression
      .
      (lowercase_identifier) @variable.other.member))
  (struct_expression
    (labeled_expression
      .
      (lowercase_identifier) @variable.other.member))
  (labeled_expression_pun
    (lowercase_identifier) @variable.other.member)
]

[
  (labeled_pattern
    .
    (lowercase_identifier) @variable.other.member)
  (labeled_pattern_pun
    (lowercase_identifier) @variable.other.member)
]

((lowercase_identifier) @variable.builtin
  (#eq? @variable.builtin "self"))

[
  (any_pattern)
  "_"
] @variable.builtin

; Labels
[
  (break_expression
    (label) @label)
  (continue_expression
    (label) @label)
  (loop_label)
] @label

; Keywords
[
  "const"
  "enum"
  "extenum"
  "let"
  "letrec"
  "struct"
  "suberror"
  "trait"
  "traitalias"
  "type"
  "typealias"
] @keyword.storage.type

[
  "async"
  "declare"
  "extern"
  "mut"
  "open"
  "priv"
  "pub"
  "readonly"
  (mutability)
  (pub_attribute)
] @keyword.storage.modifier

[
  "fn"
  "fnalias"
  "impl"
  "test"
] @keyword.function

[
  "derive"
  "extend"
  "longest"
  "using"
  "where"
  "with"
] @keyword

[
  "proof_assert"
  "proof_let"
] @keyword

[
  "defer"
  "errdefer"
] @keyword.control

[
  "and"
  "as"
  "is"
] @keyword.operator

[
  "import"
  "package"
] @keyword.control.import

[
  "else"
  "guard"
  "guard!"
  "if"
  "lexmatch"
  "lexmatch?"
  "lexscan"
  "match"
] @keyword.control.conditional

[
  "break"
  "continue"
  "for"
  "in"
  "loop"
  "nobreak"
  "while"
] @keyword.control.repeat

"return" @keyword.control.return

[
  "catch"
  "nocancel"
  "noraise"
  "raise"
  "try"
] @keyword.control.exception

(impl_definition
  "for" @keyword)

; Literals
[
  (multiline_string_literal)
  (string_interpolation)
  (string_literal)
] @string

[
  (byte_literal)
  (char_literal)
] @constant.character

(bytes_literal) @string

(regex_literal) @string.regexp

[
  (byte_escape_literal)
  (escape_sequence)
] @constant.character.escape

(integer_literal) @constant.numeric.integer

[
  (double_literal)
  (float_literal)
] @constant.numeric.float

(boolean_literal) @constant.builtin.boolean

(external_linkage
  (string_literal) @string.special)

(multiline_language) @label

; Signs
[
  "!"
  "!!"
  "!="
  "%"
  "&"
  "&&"
  "*"
  "+"
  "-"
  "->"
  "..<"
  "..<="
  "..="
  "..>"
  "..>="
  "/"
  "<"
  "<+"
  "<<"
  "<="
  "<?"
  "<|"
  "="
  "=="
  "=>"
  "=~"
  ">"
  ">.."
  ">="
  ">=.."
  ">>"
  "?"
  "^"
  "|"
  "|>"
  "||"
  "~"
  (apply_operator)
  (assign_operator)
] @operator

[
  ","
  "."
  ".."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  ".("
  "["
  "[|"
  "]"
  "{"
  "|]"
  "}"
] @punctuation.bracket

(interpolator
  [
    "\\{"
    "}"
  ] @punctuation.special)

(unfinished) @operator

[
  (attribute)
  (trait_method_default_annotation)
] @attribute

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^///"))

(block_comment) @comment.block

; #a(b=true)
((attribute_expression
  (lowercase_identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "false" "true"))
