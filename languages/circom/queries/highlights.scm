; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z\\d_]+$"))

; What is declared
(function_definition
  name: (identifier) @function)

(template_definition
  name: (identifier) @type)

(bus_definition
  name: (identifier) @type)

(bus_declaration_statement
  type: (identifier) @type)

(bus_declaration_statement
  type: (call_expression
    .
    (identifier) @type))

((identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

(parameter
  name: (identifier) @variable.parameter)

(template_definition
  (parameter_list
    (parameter
      name: (identifier) @constant)))

(bus_definition
  (parameter_list
    (parameter
      name: (identifier) @constant)))

(member_expression
  property: (property_identifier) @variable.other.member)

(signal_tags
  (identifier) @attribute)

; Calls: a template starts with a capital
(call_expression
  .
  (identifier) @function)

((call_expression
  .
  (identifier) @type)
  (#match? @type "^[A-Z]"))

((call_expression
  .
  (identifier) @function.builtin)
  (#any-of? @function.builtin "assert" "log"))

; Literals
(string) @string

(include_directive
  source: (string) @string.special.path)

(int_literal) @constant.numeric.integer

(circom_version) @constant.numeric.float

; Keywords
[
  "pragma"
  "circom"
  "custom_templates"
] @keyword.directive

[
  "bus"
  "component"
  "signal"
  "template"
  "var"
] @keyword.storage.type

[
  (custom)
  (extern_c)
  (parallel)
  (signal_visibility)
  "input"
  "output"
  "public"
] @keyword.storage.modifier

"function" @keyword.function

"include" @keyword.control.import

"main" @variable.builtin

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "while"
] @keyword.control.repeat

"return" @keyword.control.return

; Signs
[
  "!"
  "!="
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
  "-->"
  "-="
  "/"
  "/="
  "<"
  "<--"
  "<<"
  "<<="
  "<="
  "<=="
  "="
  "=="
  "==="
  "==>"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "\\"
  "\\="
  "^"
  "^="
  "|"
  "|="
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
