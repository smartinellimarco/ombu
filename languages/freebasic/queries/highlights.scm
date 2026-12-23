; From Helix (MPL-2.0).

(identifier) @variable

; Types
(type_identifier) @type.builtin

; Functions
[
  (function_declaration
    name: (identifier) @function)
  (sub_declaration
    name: (identifier) @function)
]

(call_expression
  function: (identifier) @function)

((call_expression
  function: (identifier) @function.builtin)
  (#match? @function.builtin "^(?i)(abs|asc|chr|cos|date|exp|fix|hex|instr|int|lcase|left|len|log|ltrim|mid|right|rnd|rtrim|sgn|sin|space|sqr|str|tan|time|timer|trim|ucase|val)$"
))

(parameter
  name: (identifier) @variable.parameter)

; Keywords
[
  "AS"
  "DIM"
] @keyword.storage.type

[
  "END FUNCTION"
  "END SUB"
  "FUNCTION"
  "SUB"
] @keyword.function

[
  "ELSE"
  "END IF"
  "IF"
  "THEN"
] @keyword.control.conditional

[
  "DO"
  "FOR"
  "LOOP"
  "NEXT"
  "STEP"
  "TO"
  "UNTIL"
  "WEND"
  "WHILE"
] @keyword.control.repeat

"RETURN" @keyword.control.return

[
  "INPUT"
  "PRINT"
  (sleep_statement)
] @function.builtin

[
  "AND"
  "MOD"
  "NOT"
  "OR"
] @keyword.operator

; Literals
(string_literal) @string

(number_literal) @constant.numeric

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

(comment) @comment.line
