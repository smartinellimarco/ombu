(identifier) @variable

(application
  function: (identifier) @function)

(definition
  name: (identifier) @function)

(reduction
  name: (identifier) @label)

(parameters
  (identifier) @variable.parameter)

[
  "conf"
  "eval"
  "let"
] @keyword

(step) @operator

"=" @operator

"\\" @keyword.function

[
  "->"
  ":"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^\\{-"))
