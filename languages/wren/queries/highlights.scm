; From Helix (MPL-2.0).

(name) @variable

((name) @type
  (#match? @type "^[A-Z]"))

((name) @type.builtin
  (#any-of? @type.builtin "Bool"
    "Class" "Fiber" "Fn" "List" "Map" "Null" "Num" "Object" "Range" "Sequence" "String" "System"))

((name) @variable.builtin
  (#any-of? @variable.builtin "super" "this"))

[
  (field)
  (static_field)
] @variable.other.member

(parameter) @variable.parameter

(parameter_list
  (name) @variable.parameter)

(call_expression
  (parameter_list
    (name) @variable))

((call_expression
  (parameter_list
    (name) @type))
  (#match? @type "^[A-Z]"))

(index_expression
  (_)
  .
  (name) @variable.other.member)

; Functions
(call_expression
  function: (name) @function)

(call_expression
  function: (index_expression
    (_)
    .
    (name) @function.method))

[
  (getter_definition
    .
    (name) @function.method)
  (method_definition
    .
    (name) @function.method)
  (setter_definition
    .
    (name) @function.method)
]

(constructor
  (method_definition
    .
    (name) @constructor))

[
  (infix_operator_definition
    (operator) @function.method)
  (prefix_operator_definition
    (operator) @function.method)
]

; Attributes: #a = 1
(attribute
  "#" @attribute)

(attribute
  (name) @attribute)

(attribute
  (attribute_value
    key: (name) @attribute))

(runtime_attribute) @attribute

(shebang) @keyword.directive

; Literals
[
  (raw_string)
  (string)
] @string

(import_statement
  (string) @string.special.path)

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^-?[0-9]*[.]|^-?[0-9]+e"))

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "class"
  "var"
] @keyword.storage.type

(class_definition
  "is" @keyword.storage.type)

"static" @keyword.storage.modifier

"construct" @keyword.function

[
  "as"
  "import"
] @keyword.control.import

(import_statement
  "for" @keyword.control.import)

[
  "else"
  "if"
] @keyword.control.conditional

[
  "in"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(for_statement
  "for" @keyword.control.repeat)

"return" @keyword.control.return

; Signs
[
  (operator)
  ".."
  "..."
  "="
  "?"
] @operator

((operator) @keyword.operator
  (#eq? @keyword.operator "is"))

[
  ","
  "."
  ":"
] @punctuation.delimiter

(conditional
  ":" @operator)

(call_body
  "|" @punctuation.bracket)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(string
  [
    "%("
    ")"
  ] @punctuation.special)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
