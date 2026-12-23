; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

((identifier) @variable.builtin
  (#eq? @variable.builtin "arguments"))

; Types
(type
  (identifier) @type)

[
  (generic_type
    (identifier) @type)
  (nested_type_identifier
    (identifier) @type)
  (type_identifier)
] @type

(predefined_type) @type.builtin

(type_parameter
  (identifier) @type.parameter)

[
  (class_declaration
    name: (identifier) @type)
  (class_expression
    name: (identifier) @type)
]

(class_heritage
  (identifier) @type)

((new_expression
  constructor: (identifier) @constructor))

; Functions
[
  (function_declaration
    name: (identifier) @function)
  (function_expression
    name: (identifier) @function)
]

[
  (component_declaration
    name: (identifier) @constructor)
  (fragment_declaration
    name: (identifier) @function)
]

(variable_declarator
  name: (identifier) @function
  (initializer
    [
      (arrow_function)
      (function_expression)
    ]))

(call_expression
  function: (identifier) @function)

[
  "track"
  "untrack"
] @function.builtin

; Fields
(member_expression
  property: (_) @variable.other.member)

[
  (field_definition
    property: (property_name
      (identifier) @variable.other.member))
  (pair
    key: (property_name
      (identifier) @variable.other.member))
  (pair_pattern
    key: (property_name
      (identifier) @variable.other.member))
  (property_signature
    name: (property_name
      (identifier) @variable.other.member))
]

(private_property_identifier) @variable.other.member

(object
  (shorthand_property_identifier) @variable)

(method_definition
  name: (property_name
    (identifier) @function.method))

((method_definition
  name: (property_name
    (identifier) @constructor))
  (#eq? @constructor "constructor"))

(call_expression
  function: (member_expression
    property: (_) @function.method))

; Parameters
(object_pattern
  (shorthand_property_identifier_pattern) @variable)

[
  (required_parameter
    pattern: (identifier) @variable.parameter)
  (rest_parameter
    (identifier) @variable.parameter)
  (arrow_function
    parameter: (identifier) @variable.parameter)
  (catch_clause
    parameter: (identifier) @variable.parameter)
]

(required_parameter
  pattern: (object_pattern
    [
      (shorthand_property_identifier_pattern)
      (rest_pattern
        (identifier))
    ] @variable.parameter))

; Tags
(jsx_element_name
  (identifier) @tag)

(jsx_non_namespaced_element_name
  (identifier) @tag)

((jsx_element_name
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

((jsx_non_namespaced_element_name
  (identifier) @constructor)
  (#match? @constructor "^[A-Z]"))

[
  (jsx_element_name
    (unbox_expression
      (identifier) @constructor))
  (jsx_non_namespaced_element_name
    (unbox_expression
      (identifier) @constructor))
]

(jsx_attribute
  name: (_) @attribute)

[
  (labeled_statement
    label: (identifier) @label)
  (break_statement
    (identifier) @label)
  (continue_statement
    (identifier) @label)
]

; Keywords
[
  "class"
  "const"
  "let"
  "var"
] @keyword.storage.type

[
  "abstract"
  "async"
  "declare"
  "get"
  "override"
  "readonly"
  "set"
  "static"
] @keyword.storage.modifier

[
  "component"
  "fragment"
  "function"
] @keyword.function

[
  "extends"
  "implements"
] @keyword

"#server" @keyword.directive

[
  "as"
  "export"
  "from"
  "import"
] @keyword.control.import

(import_statement
  "type" @keyword.control.import)

(export_statement
  "default" @keyword.control.import)

[
  "case"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

(switch_default
  "default" @keyword.control.conditional)

[
  "break"
  "continue"
  "do"
  "for"
  "of"
  "while"
] @keyword.control.repeat

[
  "return"
  "yield"
] @keyword.control.return

[
  "catch"
  "finally"
  "throw"
  "try"
] @keyword.control.exception

"await" @keyword.control

[
  "delete"
  "in"
  "instanceof"
  "new"
  "ref"
  "typeof"
  "void"
] @keyword.operator

(for_in_statement
  "in" @keyword.control.repeat)

(debugger_statement) @keyword.control

[
  (super)
  (this)
] @variable.builtin

; Literals
[
  (string)
  (template_string)
] @string

(escape_sequence) @constant.character.escape

(template_substitution) @none

(regex) @string.regexp

(regex_flags) @constant.character

(number) @constant.numeric

[
  (false)
  (true)
] @constant.builtin.boolean

[
  (null)
  (undefined)
] @constant.builtin

(raw_text) @none

; Signs
[
  "!"
  "!="
  "!=="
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
  "++"
  "+="
  "-"
  "--"
  "-="
  "..."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  "==="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "?"
  "??"
  "??="
  "^"
  "^="
  "|"
  "|="
  "||"
  "||="
  "~"
] @operator

(ternary_expression
  ":" @operator)

; `@count` reads what a tracked value holds
[
  (jsx_member_name
    "@" @operator)
  (unbox_expression
    "@" @operator)
]

[
  ","
  "."
  ":"
  ";"
  "?."
] @punctuation.delimiter

[
  "#["
  "#{"
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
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
]

[
  (jsx_closing_element
    [
      "</"
      ">"
    ] @punctuation.bracket)
  (jsx_opening_element
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (jsx_self_closing_element
    [
      "<"
      "/>"
    ] @punctuation.bracket)
]

(style_element
  [
    "</style>"
    "<style"
  ] @tag)

(style_element
  ">" @punctuation.bracket)

[
  (jsx_expression
    [
      "{"
      "}"
    ] @punctuation.special)
  (template_substitution
    [
      "${"
      "}"
    ] @punctuation.special)
]

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))

(hash_bang_line) @comment.line
