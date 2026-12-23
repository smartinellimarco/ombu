; From Helix (MPL-2.0).

(identifier) @variable

; Knots and stitches
(knot
  [
    "=="
    (identifier)
  ] @markup.heading.1)

(knot
  "function" @keyword.function
  (identifier) @function)

(stitch
  [
    "="
    (identifier)
  ] @markup.heading.2)

; Choices and gathers
(choice_mark) @markup.list.numbered

(gather_mark) @markup.list.unnumbered

(label
  (identifier) @label)

; Diverts
[
  "->"
  "->->"
  "<-"
] @keyword.control

(divert
  (identifier) @label)

(thread
  (identifier) @label)

(divert
  (qualified_name
    (identifier) @label))

(thread
  (qualified_name
    (identifier) @label))

(divert
  (call
    (identifier) @label))

(thread
  (call
    (identifier) @label))

(divert
  (call
    (qualified_name
      (identifier) @label)))

((divert
  (identifier) @constant.builtin)
  (#any-of? @constant.builtin "DONE" "END"))

; Declarations
[
  "CONST"
  "LIST"
  "VAR"
] @keyword.storage.type

"temp" @keyword.storage.type

"EXTERNAL" @keyword.function

"INCLUDE" @keyword.control.import

(path) @string.special.path

((global
  "CONST"
  name: (identifier) @constant))

(external
  (identifier) @function)

(list
  name: (identifier) @type.enum)

(list_value_def
  (identifier) @type.enum.variant)

(list_values
  (identifier) @type.enum.variant)

(list_values
  (qualified_name
    .
    (identifier) @type.enum
    (identifier) @type.enum.variant))

(param
  "ref" @keyword.storage.modifier)

(param
  value: (identifier) @variable.parameter)

(param
  value: (divert
    (identifier) @variable.parameter))

; Calls
(call
  (identifier) @function)

((call
  (identifier) @function.builtin)
  (#any-of? @function.builtin "CEILING"
    "CHOICE_COUNT" "FLOAT" "FLOOR" "INT" "LIST_ALL" "LIST_COUNT" "LIST_INVERT" "LIST_MAX" "LIST_MIN"
    "LIST_RANDOM" "LIST_RANGE" "LIST_VALUE" "MAX" "MIN" "POW" "RANDOM" "READ_COUNT" "SEED_RANDOM" "TURNS"
    "TURNS_SINCE"))

; Code
(code
  "~" @keyword.directive)

"return" @keyword.control.return

[
  "and"
  "has"
  "hasnt"
  "mod"
  "not"
  "or"
] @keyword.operator

(binary
  [
    "!="
    "!?"
    "%"
    "&&"
    "*"
    "+"
    "-"
    "/"
    "<"
    "<="
    "=="
    ">"
    ">="
    "?"
    "^"
    "||"
  ] @operator)

(unary
  [
    "!"
    "-"
  ] @operator)

(postfix
  [
    "++"
    "--"
  ] @operator)

(assignment
  [
    "+="
    "-="
    "="
  ] @operator)

(global
  "=" @operator)

(list
  "=" @operator)

(list_value_def
  "=" @operator)

(temp_def
  "=" @operator)

(cond_arm
  "-" @keyword.control.conditional)

(else) @keyword.control.conditional

(alt_arm
  "-" @keyword.control.repeat)

[
  "cycle"
  "once"
  "shuffle"
  "stopping"
] @keyword.control.repeat

(alternatives
  [
    "!"
    "$"
    "&"
    "~"
  ] @keyword.control.repeat)

; Literals
(string) @string

(number) @constant.numeric

(boolean) @constant.builtin.boolean

(glue) @punctuation.special

; Signs
[
  "{"
  "}"
] @punctuation.special

[
  (alternatives
    "|" @punctuation.delimiter)
  (conditional_text
    [
      "|"
      ":"
    ] @punctuation.delimiter)
]

(cond_arm
  ":" @punctuation.delimiter)

(multiline_alternatives
  ":" @punctuation.delimiter)

"," @punctuation.delimiter

(qualified_name
  "." @punctuation.delimiter)

(choice_only
  [
    "["
    "]"
  ] @punctuation.bracket)

[
  (call
    [
      "("
      ")"
    ] @punctuation.bracket)
  (label
    [
      "("
      ")"
    ] @punctuation.bracket)
  (list_value_def
    [
      "("
      ")"
    ] @punctuation.bracket)
  (params
    [
      "("
      ")"
    ] @punctuation.bracket)
  (paren
    [
      "("
      ")"
    ] @punctuation.bracket)
]

(tag) @attribute

(line_comment) @comment.line

[
  (block_comment)
  (todo_comment)
] @comment.block
