(identifier) @variable

(parameter
  name: (identifier) @variable.parameter)

(extends_clause
  (parent_arguments
    (identifier) @variable.parameter))

(annotation_argument
  name: (identifier) @variable.parameter)

(field_identifier) @variable.other.member

(field_declaration
  name: (identifier) @variable.other.member)

(field_initializer
  name: (identifier) @variable.other.member)

(field_pattern
  name: (identifier) @variable.other.member
  ":")

"_" @variable.builtin

(annotation
  [
    "@"
    name: (identifier)
  ] @attribute)

(contract_state
  [
    "@"
    address: (identifier)
  ] @attribute)

; Types
(type_identifier) @type

(enum_member
  name: (type_identifier) @type.enum.variant)

(constant_declaration
  name: (type_identifier) @constant)

(struct_expression
  name: (type_identifier) @constructor)

(call_expression
  function: (type_identifier) @constructor)

(member_expression
  name: (type_identifier) @type.enum.variant)

; In a value a capital is a constant, unless something of it is taken
((type_identifier) @constant
  (#has-parent? @constant annotation_argument argument_list array_expression array_type assignment_statement binary_expression block constant_declaration field_initializer if_expression index_expression interpolation let_statement parenthesized_expression repeat_expression return_statement token_amount tuple_expression unary_expression))

(array_type
  element: (type_identifier) @type)

((type_identifier) @type.builtin
  (#any-of? @type.builtin "Address" "Bool" "ByteVec" "I256" "U256"))

((type_identifier) @constant.builtin
  (#eq? @constant.builtin "ALPH"))

; Functions
(function_declaration
  name: (_) @function)

(call_expression
  function: [
    (identifier) @function
    (member_expression
      name: (field_identifier) @function.method)
  ])

; callerAddress!()
(builtin_identifier) @function.builtin

(builtin_identifier
  (identifier) @function.builtin)

(function_declaration
  name: (builtin_identifier
    (identifier) @function))

; Words
"import" @keyword.control.import

[
  "AssetScript"
  "Contract"
  "Interface"
  "TxScript"
  "const"
  "enum"
  "event"
  "let"
  "mapping"
  "struct"
] @keyword.storage.type

[
  "Abstract"
  "embeds"
  "extends"
  "implements"
  "mut"
  "pub"
] @keyword.storage.modifier

"fn" @keyword.function

"return" @keyword.control.return

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "while"
] @keyword.control.repeat

[
  "after"
  "approve"
  "before"
  "emit"
  "test"
  "with"
] @keyword

; Values
(number) @constant.numeric.integer

(amount
  "alph" @type.builtin)

(boolean) @constant.builtin.boolean

[
  (address)
  (byte_vector)
] @constant

[
  (byte_string)
  (string)
  (template_string)
] @string

(import_statement
  path: (string) @string.special.path)

(escape_sequence) @constant.character.escape

(interpolation) @none

; Signs
[
  "!"
  "!="
  "%"
  "&"
  "&&"
  "*"
  "**"
  "*="
  "+"
  "++"
  "+="
  "-"
  "-="
  "->"
  "/"
  "/="
  "<"
  "<<"
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  "\\"
  "^"
  "|"
  "|**|"
  "|*|"
  "|+|"
  "|-|"
  "||"
  "⊕"
  "⊖"
  "⊗"
] @operator

(builtin_identifier
  "!" @function.builtin)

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

(interpolation
  [
    "${"
    "}"
  ] @punctuation.special)

(comment) @comment.line
