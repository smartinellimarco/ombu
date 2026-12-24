; References
(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "bodyContent" "foreach" "macro" "template"))

(property) @variable.other.member

(call
  function: (member
    property: (property) @function.method))

(parameter
  (reference
    (identifier) @variable.parameter))

[
  "$"
  "$!"
] @punctuation.special

(reference
  [
    "{"
    "}"
  ] @punctuation.special)

; Directives
(macro_name) @function

[
  "#define"
  "#evaluate"
  "#macro"
  "#set"
] @keyword.directive

[
  "#else"
  "#elseif"
  "#if"
] @keyword.control.conditional

[
  "#foreach"
  "in"
] @keyword.control.repeat

[
  "#include"
  "#parse"
] @keyword.control.import

[
  "#break"
  "#stop"
] @keyword.control.return

"#end" @keyword

(if_directive
  "#end" @keyword.control.conditional)

(foreach_directive
  "#end" @keyword.control.repeat)

(define_directive
  "#end" @keyword.directive)

(macro_directive
  "#end" @keyword.directive)

; Values
(string) @string

(number) @constant.numeric

(boolean) @constant.builtin.boolean

(null) @constant.builtin

(escape) @constant.character.escape

(word) @constant

(pair
  key: (word) @variable.other.member)

[
  "and"
  "eq"
  "ge"
  "gt"
  "le"
  "lt"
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
  "-"
  ".."
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "||"
] @operator

; Signs
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  "#[["
  "]]#"
] @punctuation.special

[
  ","
  "."
  ":"
  "|"
] @punctuation.delimiter

(comment) @comment.line

(block_comment) @comment.block
