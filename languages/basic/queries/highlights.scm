; From Helix (MPL-2.0).

(identifier) @variable

(function_call
  .
  (identifier) @function)

(array_declaration
  .
  (identifier) @variable)

; Keywords
[
  "DATA"
  "DIM"
  "LET"
] @keyword.storage.type

[
  "INPUT"
  "PRINT"
  "READ"
] @function.builtin

[
  "IF"
  "THEN"
] @keyword.control.conditional

[
  "FOR"
  "NEXT"
  "STEP"
  "TO"
] @keyword.control.repeat

[
  "GOSUB"
  "GOTO"
  (end_statement)
] @keyword.control

(return_statement) @keyword.control.return

[
  "AND"
  "NOT"
  "OR"
  "and"
  "or"
] @keyword.operator

; Literals
(string) @string

(number) @constant.numeric

(line_number_statement
  line_number: (number) @label)

(line_number
  (number) @label)

; Signs
[
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "<>"
  "="
  ">"
  ">="
  "^"
] @operator

[
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

[
  (comment)
  (rem_statement)
] @comment.line
