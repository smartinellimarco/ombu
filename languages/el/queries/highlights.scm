(identifier) @variable

; https://jakarta.ee/specifications/pages/3.1/jakarta-server-pages-spec-3.1#implicit-objects
((identifier) @variable.builtin
  (#any-of? @variable.builtin
    "application" "applicationScope" "cc" "component" "cookie" "facesContext" "flash" "header" "headerValues"
    "initParam" "pageContext" "pageScope" "param" "paramValues" "request" "requestScope" "resource"
    "session" "sessionScope" "view"))

(property) @variable.other.member

(call_expression
  function: (member_expression
    property: (property) @function.method))

(call_expression
  function: (identifier) @function)

(qualified_name
  name: (identifier) @function)

(namespace) @namespace

(parameters
  (identifier) @variable.parameter)

(lambda_expression
  parameters: (identifier) @variable.parameter)

(pair
  key: (identifier) @variable.other.member)

(string) @string

(escape) @constant.character.escape

(number) @constant.numeric

(boolean) @constant.builtin.boolean

(null) @constant.builtin

[
  "and"
  "div"
  "empty"
  "eq"
  "ge"
  "gt"
  "instanceof"
  "le"
  "lt"
  "mod"
  "ne"
  "not"
  "or"
] @keyword.operator

[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "+="
  "-"
  "->"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "||"
] @operator

(ternary_expression
  [
    ":"
    "?"
  ] @keyword.control.conditional)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  "."
  ";"
] @punctuation.delimiter

(pair
  ":" @punctuation.delimiter)

(qualified_name
  ":" @punctuation.delimiter)
