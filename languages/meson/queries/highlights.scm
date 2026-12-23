; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "build_machine" "host_machine" "meson" "target_machine"))

(member
  name: (identifier) @variable.other.member)

; Calls
(call
  function: [
    (identifier) @function
    (member
      name: (identifier) @function.method)
  ])

((call
  function: (identifier) @keyword.control.import)
  (#any-of? @keyword.control.import "import" "subdir"))

((call
  function: (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "assert" "error" "warning"))

(named_argument
  name: (identifier) @variable.parameter)

; Literals
(string) @string

(pair
  key: (string) @variable.other.member)

(placeholder
  "@" @punctuation.special)

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(boolean) @constant.builtin.boolean

(comment) @comment.line

; Keywords
[
  "and"
  "in"
  "not"
  "or"
] @keyword.operator

[
  "elif"
  "else"
  "endif"
  "if"
] @keyword.control.conditional

[
  "endforeach"
  "foreach"
  (break)
  (continue)
] @keyword.control.repeat

[
  "endtestcase"
  "testcase"
] @keyword.control.exception

; Signs
[
  "!="
  "%"
  "*"
  "+"
  "+="
  "-"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

(ternary
  [
    ":"
    "?"
  ] @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
