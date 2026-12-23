(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

; The values of the block and the network a program runs in
(member_expression
  object: (identifier) @variable.builtin
  (#any-of? @variable.builtin "block" "network"))

(self) @variable.builtin

"_" @variable.builtin

(parameter
  name: (identifier) @variable.parameter)

(field_identifier) @variable.other.member

(field_declaration
  name: (identifier) @variable.other.member)

(field_initializer
  name: (identifier) @variable.other.member)

(shorthand_initializer
  (identifier) @variable.other.member)

(annotation_argument
  name: (identifier) @variable.parameter)

(annotation
  [
    "@"
    name: (identifier)
  ] @attribute)

(constant_declaration
  name: (identifier) @constant)

(constant_parameter
  name: (identifier) @constant)

; Paths
(program_id) @namespace

(scoped_identifier
  path: (identifier) @namespace)

(scoped_identifier
  path: (identifier) @type
  (#match? @type "^[A-Z]"))

(scoped_identifier
  name: (identifier) @variable)

(scoped_identifier
  name: (identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]*$"))

(scoped_type_identifier
  path: (identifier) @namespace)

; Types
(type_identifier) @type

(struct_expression
  name: [
    (generic_path
      path: [
        (identifier) @constructor
        (scoped_identifier
          name: (identifier) @constructor)
      ])
    (identifier) @constructor
    (scoped_identifier
      name: (identifier) @constructor)
  ])

(struct_declaration
  name: (identifier) @type)

(record_declaration
  name: (identifier) @type)

(interface_declaration
  name: (identifier) @type)

(dynamic_expression
  interface: (identifier) @type
  (#match? @type "^[A-Z]"))

(primitive_type) @type.builtin

[
  "Final"
  "Fn"
  "Future"
] @type.builtin

; Functions
(function_declaration
  name: (identifier) @function)

(call_expression
  function: [
    (dynamic_expression
      name: (identifier) @function)
    (generic_path
      path: [
        (identifier) @function
        (scoped_identifier
          name: (identifier) @function)
      ])
    (identifier) @function
    (member_expression
      name: (field_identifier) @function.method)
    (scoped_identifier
      name: (identifier) @function)
  ])

(call_expression
  function: [
    (generic_path
      path: (identifier) @function.builtin)
    (identifier) @function.builtin
  ]
  (#match? @function.builtin "^(assert|assert_eq|assert_neq|_[a-z].*)$"))

; Words
"import" @keyword.control.import

[
  "const"
  "interface"
  "let"
  "mapping"
  "program"
  "record"
  "storage"
  "struct"
] @keyword.storage.type

[
  "async"
  "dyn"
  "export"
  "final"
  "view"
  (visibility)
] @keyword.storage.modifier

[
  "constructor"
  "fn"
  "function"
  "inline"
  "script"
  "transition"
] @keyword.function

"return" @keyword.control.return

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "in"
] @keyword.control.repeat

"as" @keyword.operator

(dynamic_type
  [
    "dyn"
    "record"
  ] @type.builtin)

; Values
(integer) @constant.numeric.integer

; pair.0
(member_expression
  name: (integer) @variable.other.member)

(boolean) @constant.builtin.boolean

(none) @constant.builtin

(address) @constant

((identifier) @constant
  (#match? @constant "^sign1[a-z0-9]{100,}$"))

[
  (identifier_literal)
  (string)
] @string

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "&&="
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "+="
  "-"
  "-="
  "->"
  ".."
  "..="
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
] @operator

(dynamic_expression
  "@" @operator)

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(conditional_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(constant_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(constant_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)

(final_type
  [
    "<"
    ">"
  ] @punctuation.bracket)

(line_comment) @comment.line

(block_comment) @comment.block
