; From Helix (MPL-2.0).

; Sites, snippets and named routes
(site_address) @markup.heading

[
  (named_route_identifier)
  (snippet_name)
] @function

; Directives
(directive_name) @variable.other.member

(argument) @string

((directive
  name: (directive_name) @keyword.control.import)
  (#eq? @keyword.control.import "import"))

((directive
  name: (directive_name) @_name
  .
  (argument) @function)
  (#any-of? @_name "import" "invoke"))

((directive
  name: (directive_name) @_name
  .
  (argument) @string.special.path)
  (#eq? @_name "import")
  (#match? @string.special.path "[/*.]"))

((directive
  (argument) @string.special.path)
  (#match? @string.special.path "^/"))

((argument) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "off" "on"))

; Matchers
(matcher_identifier) @label

(matcher
  "*" @operator)

(matcher_directive_name) @variable.other.member

[
  "not"
  "expression"
] @keyword.operator

[
  (path)
  (path_matcher)
] @string.special.path

; Values
[
  (cel_expression)
  (heredoc)
  (interpreted_string_literal)
  (raw_string_literal)
  "`"
] @string

[
  (heredoc_end)
  (heredoc_start)
] @label

(escape_sequence) @constant.character.escape

[
  (ip_address_or_cidr)
  (network_address)
] @markup.link.url

[
  (environment_variable)
  (placeholder)
] @variable.builtin

[
  (duration_literal)
  (int_literal)
  (status_code_fallback)
] @constant.numeric

[
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
