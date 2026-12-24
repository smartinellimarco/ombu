; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment
  (comment_content) @injection.content
  (#set! injection.language "comment"))

(block_comment
  (comment_content) @injection.content
  (#set! injection.language "comment"))

(block_documentation_comment
  (comment_content) @injection.content
  (#set! injection.language "markdown"))

((generalized_string
  function: (identifier) @_name
  (string_content) @injection.content)
  (#any-of? @_name "re" "rex")
  (#set! injection.language "regex"))

((generalized_string
  function: (identifier) @_name
  (string_content) @injection.content)
  (#eq? @_name "sql")
  (#set! injection.language "sql"))

; fmt"{name}"
((generalized_string
  function: (identifier) @_name
  (string_content) @injection.content)
  (#any-of? @_name "fmt")
  (#set! injection.language "nim-format-string"))

; &"{name}"
((prefix_expression
  operator: (operator) @_operator
  (interpreted_string_literal
    (string_content) @injection.content))
  (#eq? @_operator "&")
  (#set! injection.language "nim-format-string"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
