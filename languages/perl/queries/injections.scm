; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((pod) @injection.content
  (#set! injection.language "pod"))

; s/a/$b + 1/e runs its replacement
((substitution_regexp
  (replacement) @injection.content
  (substitution_regexp_modifiers) @_modifiers)
  (#match? @_modifiers "e")
  (#set! injection.language "perl")
  (#set! injection.include-children))

; The language of a heredoc is its end: <<~SQL
((heredoc_content
  (heredoc_end) @injection.language) @injection.content
  (#not-any-of? @injection.language "EOF" "EOL" "EOT" "END" "HELP"))

; printf("%d", $n)
((function_call_expression
  function: (function) @_name
  [
    (interpolated_string_literal
      (string_content) @injection.content)
    (list_expression
      .
      (interpolated_string_literal
        (string_content) @injection.content))
    (list_expression
      .
      (string_literal
        (string_content) @injection.content))
    (string_literal
      (string_content) @injection.content)
  ])
  (#any-of? @_name "printf" "sprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

((ambiguous_function_call_expression
  function: (function) @_name
  .
  [
    (interpolated_string_literal
      (string_content) @injection.content)
    (list_expression
      .
      (interpolated_string_literal
        (string_content) @injection.content))
    (list_expression
      .
      (string_literal
        (string_content) @injection.content))
    (string_literal
      (string_content) @injection.content)
  ])
  (#any-of? @_name "printf" "sprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; `ls $a`, qx{ls} and system("ls $a")
((command_string
  (string_content) @injection.content)
  (#set! injection.language "bash"))

([
  (ambiguous_function_call_expression
    function: (function) @_name
    .
    (_
      (string_content) @injection.content))
  (function_call_expression
    function: (function) @_name
    .
    (_
      (string_content) @injection.content))
]
  (#any-of? @_name "exec" "system")
  (#set! injection.language "bash"))

; $dbh->selectall_arrayref("SELECT 1", {})
((method_call_expression
  method: (method) @_name
  [
    (list_expression
      .
      (_
        (string_content) @injection.content))
    (interpolated_string_literal
      (string_content) @injection.content)
    (string_literal
      (string_content) @injection.content)
  ])
  (#match? @_name "^(do|prepare|prepare_cached|select(all|col|row)_(array|arrayref|hashref))$")
  (#set! injection.language "sql"))

; m/a/, qr/a/ and s/a//, without what their names stand for
((regexp_content
  [
    (array)
    (array_element_expression)
    (escape_sequence) @injection.content
    (escaped_delimiter) @injection.content
    (hash_element_expression)
    (scalar)
    (slice_expression)
    "not-interpolated"
  ]*) @injection.content
  (#set! injection.include-unnamed-children)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
([
  (escape_sequence)
  (escaped_delimiter)
] @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(heredoc_content
  [
    (array)
    (array_element_expression)
    (hash_element_expression)
    (scalar)
    (slice_expression)
  ] @injection.word)

(string_content
  [
    (array)
    (array_element_expression)
    (hash_element_expression)
    (scalar)
    (slice_expression)
  ] @injection.word)
