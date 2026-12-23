; From nvim-treesitter (Apache-2.0).

(ident) @variable

(closure_variables
  (ident) @variable.parameter)

[
  "_"
  (metadata)
  (noop)
] @variable.builtin

; Every function is of the language, a program has no way to write one
(function_call
  function_name: (ident) @function.builtin)

; Literals

(comment) @comment.line

[
  (raw_string)
  (string)
] @string

(string_template) @none

(string_template
  [
    "{{"
    "}}"
  ] @punctuation.special)

(regex) @string.regexp

[
  (escape_sequence)
  (raw_string_escape_sequence)
  (regex_escape_sequence)
] @constant.character.escape

[
  (index)
  (integer)
] @constant.numeric.integer

(float) @constant.numeric.float

(timestamp) @constant.numeric

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Keywords

"return" @keyword.control.return

"abort" @keyword.control.exception

(break) @keyword.control.repeat

[
  "else"
  "if"
] @keyword.control.conditional

; Signs

[
  "!"
  "!="
  "&&"
  "*"
  "+"
  "-"
  "->"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "??"
  "|"
  "|="
  "||"
] @operator

[
  ","
  ":"
  ";"
] @punctuation.delimiter

; The event and the sign of a path are the same token
"." @punctuation.delimiter

(query
  (event) @variable.builtin)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(closure_variables
  [
    "|"
    "||"
  ] @punctuation.bracket)

; Members

(field) @variable.other.member

(path
  (string) @variable.other.member)

(key
  (string) @variable.other.member)

(named_argument
  name: _ @variable.parameter)
