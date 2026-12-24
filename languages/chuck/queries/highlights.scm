(identifier) @variable

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

; Types

(type
  (identifier) @type)

((type
  (identifier) @type.builtin)
  (#any-of? @type.builtin
    "auto" "complex" "dur" "float" "int" "polar" "string" "time" "vec2" "vec3" "vec4" "void"))

(class_definition
  name: (identifier) @type)

(interface_definition
  name: (identifier) @type)

; 2::second

(duration
  unit: (identifier) @type)

((identifier) @type.builtin
  (#any-of? @type.builtin "day" "hour" "minute" "ms" "samp" "second" "week")
  (#has-parent? @type.builtin "duration"))

; Names

(parameter
  name: (identifier) @variable.parameter)

(member_expression
  property: (identifier) @variable.other.member)

; Functions

(function_definition
  name: (identifier) @function)

(class_body
  (function_definition
    name: (identifier) @function.method))

(function_definition
  name: [
    "@construct"
    "@destruct"
  ] @constructor)

(function_definition
  name: (operator) @operator)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (member_expression
    property: (identifier) @function.method))

; What the language brings

((identifier) @constant.builtin
  (#any-of? @constant.builtin "NULL" "maybe" "null" "pi")
  (#not-has-parent? @constant.builtin "member_expression" "declarator" "parameter"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "adc" "blackhole" "chout" "cherr" "dac" "me" "now" "super" "this"))

(member_expression
  property: (identifier) @variable.other.member
  (#any-of? @variable.other.member "adc" "chout" "cherr" "dac" "me" "now"))

; Literals

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(string) @string

(character) @constant.character

(import_statement
  (string) @string.special.path)

(example_statement
  (string) @string.special.path)

(doc_statement
  (string) @comment.block.documentation)

(escape_sequence) @constant.character.escape

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

; Signs

(binary_expression
  operator: _ @operator)

(chuck_expression
  operator: _ @operator)

(unary_expression
  operator: _ @operator)

(update_expression
  [
    "++"
    "--"
  ] @operator)

(cast_expression
  "$" @operator)

(duration
  "::" @operator)

(type
  "@" @operator)

(conditional_expression
  [
    ":"
    "?"
  ] @operator)

[
  ","
  "."
  ";"
] @punctuation.delimiter

(for_each_statement
  ":" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(type
  [
    "<"
    ">"
  ] @punctuation.bracket)

[
  "#("
  "%("
  "<<<"
  ">>>"
  "@("
] @punctuation.special

; Keywords

[
  "class"
  "interface"
] @keyword.storage.type

[
  "fun"
  "function"
  "@operator"
] @keyword.function

[
  "const"
  "external"
  "global"
  "private"
  "protected"
  "public"
  "pure"
  "static"
] @keyword.storage.modifier

[
  "extends"
  "implements"
] @keyword

[
  "@doc"
  "@example"
  "@import"
] @keyword.directive

[
  "else"
  "if"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "repeat"
  "until"
  "while"
] @keyword.control.repeat

"return" @keyword.control.return

[
  "new"
  "sizeof"
  "spork"
  "typeof"
] @keyword.operator
