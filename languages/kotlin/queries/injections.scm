; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (multiline_comment)
] @injection.content
  (#set! injection.language "comment"))

((call_expression
  (navigation_expression
    (string_literal
      (string_content) @injection.content)
    (navigation_suffix
      (simple_identifier) @_function)))
  (#eq? @_function "toRegex")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((call_expression
  (simple_identifier) @_function
  (call_suffix
    (value_arguments
      .
      (value_argument
        (string_literal
          (string_content) @injection.content)))))
  (#eq? @_function "Regex")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((character_escape_seq) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((character_escape_seq) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(string_literal
  [
    (interpolated_expression)
    (interpolated_identifier)
    (interpolation_expression_end)
    (interpolation_expression_start)
    (interpolation_identifier_start)
  ] @injection.word)
