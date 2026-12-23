(identifier) @variable

(type_identifier) @type

(constant) @constant

; Definitions

[
  "component"
  "locale"
  "module"
  "provider"
  "routes"
  "store"
  "style"
  "suite"
  "test"
  "type"
] @keyword.storage.type

[
  "const"
  "get"
  "let"
  "property"
  "signal"
  "state"
] @keyword.storage

[
  "async"
  "global"
] @keyword.storage.modifier

"fun" @keyword.function

[
  "connect"
  "exposing"
  "use"
] @keyword.control.import

[
  "case"
  "else"
  "if"
  "when"
] @keyword.control.conditional

"for" @keyword.control.repeat

"return" @keyword.control.return

[
  "await"
  "dbg"
  "dbg!"
  "decode"
  "defer"
  "emit"
  "encode"
  "next"
  "provide"
  "using"
  "with"
] @keyword

[
  "as"
  "of"
  "or"
] @keyword.operator

(for_expression
  "of" @keyword.control.repeat)

(function_definition
  name: (identifier) @function)

[
  (get_definition
    name: (identifier) @variable.other.member)
  (property_definition
    name: (identifier) @variable.other.member)
  (signal_definition
    name: (identifier) @variable.other.member)
  (state_definition
    name: (identifier) @variable.other.member)
  (with_definition
    name: (identifier) @variable.other.member)
]

(style_definition
  name: (identifier) @label)

(argument
  name: (identifier) @variable.parameter)

(module_definition
  name: (type_path
    (type_identifier) @namespace))

(type_variable
  (identifier) @type.parameter)

(variant
  name: (type_identifier) @type.enum.variant)

(field_definition
  name: (identifier) @variable.other.member)

(locale_definition
  name: (identifier) @label)

(path) @string.special.path

; Expressions

(access
  field: (identifier) @variable.other.member)

(access
  field: (type_identifier) @type.enum.variant)

(access
  object: (type_identifier) @namespace)

(access
  object: (access
    object: (type_identifier) @namespace
    field: (type_identifier) @namespace))

(call
  function: (identifier) @function)

(call
  function: (access
    field: (identifier) @function))

(call
  function: (type_identifier) @type.enum.variant)

(binary_expression
  operator: "|>"
  right: [
    (identifier) @function
    (access
      field: (identifier) @function)
  ])

(type_pattern
  name: (type_path
    (type_identifier) @type.enum.variant .))

(field
  name: (identifier) @variable.other.member)

(field_pattern
  name: (identifier) @variable.other.member)

(field_access
  field: (identifier) @variable.other.member)

(exposed
  name: (identifier) @variable.other.member)

(discard) @comment

(builtin) @variable.builtin

(env) @constant.builtin

(directive_name) @function.builtin

(directive
  language: (identifier) @constant)

(locale_key) @string.special.symbol

; Literals

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(boolean) @constant.builtin.boolean

[
  "\""
  "`"
  (heredoc_content)
  (js_content)
  (string)
] @string

(escape_sequence) @constant.character.escape

(heredoc_start) @operator

[
  (heredoc_end)
  (heredoc_name)
] @label

(regexp) @string.regexp

(regexp_flags) @constant.character

(interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)

(js_interpolation
  [
    "#{"
    "}"
  ] @punctuation.special)

; HTML

(tag_name) @tag

(start_tag
  name: (type_path
    (type_identifier) @constructor))

(self_closing_tag
  name: (type_path
    (type_identifier) @constructor))

(end_tag
  name: (type_path
    (type_identifier) @constructor))

(attribute_name) @attribute

(applied_style
  name: (identifier) @label)

[
  (start_tag
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (self_closing_tag
    [
      "/>"
      "<"
    ] @punctuation.bracket)
  (end_tag
    [
      "</"
      ">"
    ] @punctuation.bracket)
  (html_fragment
    [
      "</>"
      "<>"
    ] @punctuation.bracket)
]

; Styles

(property_name) @variable.other.member

((property_name) @variable
  (#match? @variable "^--"))

(selector) @tag

(at_keyword) @keyword.directive

(at_query) @string

(css_word) @constant.builtin

((css_word) @variable
  (#match? @variable "^--"))

(css_function
  (css_word) @function.builtin)

(css_number) @constant.numeric

(unit) @type.builtin

(css_color) @constant.numeric

(css_important) @keyword.storage.modifier

(css_sign) @punctuation.delimiter

; Signs

[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "**"
  "+"
  "-"
  "->"
  "..."
  "/"
  "<="
  "="
  "=="
  "=>"
  ">="
  "|"
  "|>"
  "||"
] @operator

(route
  "*" @string.special.path)

(binary_expression
  operator: [
    "<"
    ">"
  ] @operator)

[
  ","
  "."
  "::"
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

((comment) @comment.line
  (#match? @comment.line "^//"))

((comment) @comment.block
  (#match? @comment.block "^/\\*"))
