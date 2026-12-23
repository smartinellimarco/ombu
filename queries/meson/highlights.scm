; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "build_machine" "host_machine" "meson" "target_machine"))

(normal_command
  command: (identifier) @function)

(expression_statement
  function: (normal_command
    command: (identifier) @function.method))

(expression_statement
  property: (identifier) @variable.other.member)

((normal_command
  command: (identifier) @keyword.control.import)
  (#any-of? @keyword.control.import "import" "subdir"))

((normal_command
  command: (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "assert" "error" "warning"))

; Named arguments
(pair
  key: (identifier) @variable.parameter)

; Literals
(string) @string

(pair
  key: (string) @variable.other.member)

(formatunit
  "@" @punctuation.special)

(formatunit
  (identifier) @variable)

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

(bool) @constant.builtin.boolean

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
  (keyword_break)
  (keyword_continue)
] @keyword.control.repeat

((identifier) @keyword.control.repeat
  (#any-of? @keyword.control.repeat "break" "continue"))

; Signs
[
  "!="
  "+"
  "+="
  "-="
  "/"
  "/="
  "<"
  "="
  "=="
  ">"
  ">="
] @operator

(ternaryoperator
  "?" @keyword.control.conditional)

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(ternaryoperator
  ":" @keyword.control.conditional)
