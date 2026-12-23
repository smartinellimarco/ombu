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
  (#not-any-of? @injection.language "EOF" "EOL" "EOT" "END"))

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
  (#set! injection.language "printf"))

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
  (#set! injection.language "printf"))
