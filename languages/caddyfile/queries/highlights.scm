; Directives
(directive_name) @variable.other.member

(argument) @string

; Numbers, sizes, times and codes: 10, 1.5GB, 1m30s, 4xx
((argument) @constant.numeric
  (#match? @constant.numeric "^-?([0-9][0-9.]*(ns|us|µs|ms|[smhdkKMGTPE]?i?B?))+$|^[1-5]xx$"))

((argument) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "off" "on" "true"))

; https://a.b, localhost:80, 10.0.0.1, :8080
((argument) @markup.link.url
  (#match? @markup.link.url "^([a-z0-9+]+://|:[0-9]+|localhost\\b|[0-9]+(\\.[0-9]+){3})"))

((argument) @string.special.path
  (#match? @string.special.path "^[/*.]"))

((directive
  name: (directive_name) @keyword.control.import)
  (#any-of? @keyword.control.import "import" "invoke"))

(import
  name: _ @keyword.control.import)

((directive
  name: (directive_name) @_name
  .
  (argument) @function)
  (#any-of? @_name "import" "invoke")
  (#not-match? @function "[/*.]"))

((import
  .
  (directive_name)
  .
  (argument) @function)
  (#not-match? @function "[/*.]"))

((directive
  name: (directive_name) @_name
  .
  (argument) @string.special.path)
  (#eq? @_name "import")
  (#match? @string.special.path "[/*.]"))

((import
  .
  (directive_name)
  .
  (argument) @string.special.path)
  (#match? @string.special.path "[/*.]"))

; Sites, snippets and named routes
(site_address) @markup.heading

[
  (route_name)
  (snippet_name)
] @function

; Matchers
(matcher) @label

(any) @operator

"not" @keyword.operator

; expression {method} == "a"
((directive
  name: (directive_name) @keyword.operator)
  (#eq? @keyword.operator "expression"))

[
  (expression)
  (heredoc)
  (raw_string)
  (string)
] @string

[
  (heredoc_end)
  (heredoc_start)
] @label

(escape_sequence) @constant.character.escape

(placeholder) @variable.builtin

(environment_variable
  (variable_name) @variable.builtin)

(environment_variable
  [
    "{$"
    ":"
    "}"
  ] @punctuation.special)

"," @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
