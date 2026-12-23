(identifier) @variable

; Types

(type_identifier) @type

(primitive_type) @type.builtin

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "BigDecimal" "BigInteger" "Boolean" "Byte" "Character" "Class" "Double" "Float" "Integer" "List"
    "Long" "Map" "Number" "Object" "Set" "Short" "String"))

(type_parameter
  name: (type_identifier) @type.parameter)

(wildcard_type
  "?" @type.builtin)

; Without its import read, a name with a capital is a class
((identifier) @type
  (#match? @type "^[A-Z]"))

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

; Packages

(qualified_name
  (identifier) @namespace)

(scoped_type
  (identifier) @namespace)

((import_statement
  (qualified_name
    (identifier) @type))
  (#match? @type "^[A-Z]"))

((import_statement
  alias: (identifier) @type)
  (#match? @type "^[A-Z]"))

(wildcard) @operator

; Members and parameters

((member_expression
  member: (identifier) @variable.other.member)
  (#not-match? @variable.other.member "^[A-Z]"))

(member_expression
  member: [
    "class"
    (super)
    (this)
  ] @variable.other.member)

(class_body
  (variable_declaration
    (variable
      name: (identifier) @variable.other.member)))

(enum_body
  (variable_declaration
    (variable
      name: (identifier) @variable.other.member)))

((class_body
  (variable_declaration
    (variable
      name: (identifier) @constant)))
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

(entry
  key: [
    (identifier)
    (number)
    (string)
  ] @variable.other.member)

(arguments
  (entry
    key: (identifier) @variable.parameter))

(annotation
  (arguments
    (assignment_expression
      left: (identifier) @variable.parameter)))

(parameter
  name: (identifier) @variable.parameter)

(lambda_expression
  parameters: (identifier) @variable.parameter)

(catch_clause
  name: (identifier) @variable.parameter)

(enum_constant
  name: (identifier) @type.enum.variant)

((identifier) @variable.builtin
  (#eq? @variable.builtin "it")
  (#is-not? local))

[
  (super)
  (this)
] @variable.builtin

; Functions

(call_expression
  function: (identifier) @function)

(command_expression
  function: (identifier) @function)

(command_expression
  (identifier) @function
  .
  arguments: (_))

(call_expression
  function: (member_expression
    member: (identifier) @function.method))

(call_expression
  function: (call_expression
    function: (identifier) @function))

(command_expression
  function: (member_expression
    member: (identifier) @function.method))

(member_expression
  [
    ".&"
    "::"
  ]
  member: (identifier) @function.method)

((call_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "print" "printf" "println" "sprintf"))

((command_expression
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin "print" "printf" "println" "sprintf"))

(method_declaration
  name: (_) @function)

(class_body
  (method_declaration
    name: (_) @function.method))

(enum_body
  (method_declaration
    name: (_) @function.method))

(constructor_declaration
  name: (_) @constructor)

(new_expression
  type: [
    (generic_type
      (type_identifier) @constructor)
    (scoped_type
      (type_identifier) @constructor
      .)
    (type_identifier) @constructor
  ])

(annotation
  "@" @attribute
  name: (qualified_name
    (identifier) @attribute))

; A block of a specification of Spock is a label
(labeled_statement
  label: (identifier) @label)

(break_statement
  label: (identifier) @label)

(continue_statement
  label: (identifier) @label)

; Literals

(string) @string

(string
  [
    "$/"
    "/"
    "/$"
  ]) @string.regexp

(interpolation) @none

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[0-9][0-9_]*([.]|[eE]|[fFdD]$)"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

(shebang) @keyword.directive

(line_comment) @comment.line

(block_comment) @comment.block

((block_comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

[
  "assert"
  "extends"
  "implements"
  "permits"
  "throws"
] @keyword

(method_declaration
  "default" @keyword)

(wildcard_type
  "super" @keyword)

(synchronized_statement
  "synchronized" @keyword)

[
  "!in"
  "!instanceof"
  "as"
  "in"
  "instanceof"
  "new"
] @keyword.operator

(for_statement
  "in" @keyword.control.repeat)

[
  "@interface"
  "class"
  "def"
  "enum"
  "interface"
  "record"
  "trait"
  "var"
] @keyword.storage.type

(member_expression
  member: "class" @variable.other.member)

(modifier) @keyword.storage.modifier

(import_statement
  "static" @keyword.storage.modifier)

(initializer
  "static" @keyword.storage.modifier)

[
  "import"
  "package"
] @keyword.control.import

(import_statement
  "as" @keyword.control.import)

[
  "case"
  "else"
  "if"
  "switch"
  "when"
] @keyword.control.conditional

(switch_case
  "default" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "while"
] @keyword.control.repeat

"await" @keyword.control

"return" @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

; Punctuation

[
  "!"
  "!="
  "!=="
  "%"
  "%="
  "&"
  "&&"
  "&="
  "*"
  "**"
  "**="
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".."
  "..."
  "..<"
  "/="
  "<"
  "<.."
  "<..<"
  "<<"
  "<<="
  "<="
  "<=>"
  "="
  "=="
  "==="
  "==>"
  "==~"
  "=~"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?:"
  "?="
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

(binary_expression
  "/" @operator)

[
  ","
  "."
  ".&"
  ".@"
  "*."
  ":"
  "::"
  ";"
  "?."
  "?.@"
  "??."
] @punctuation.delimiter

[
  "("
  ")"
  "?["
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

(ternary_expression
  [
    ":"
    "?"
  ] @operator)

(interpolation
  "$" @punctuation.special)

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)
