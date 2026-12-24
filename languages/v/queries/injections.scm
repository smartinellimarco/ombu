; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((hash_statement) @injection.content
  (#set! injection.language "c"))

((sql_expression) @injection.content
  (#set! injection.language "sql"))

((call_expression
  name: (selector_expression
    field: (reference_expression
      (identifier) @_name))
  arguments: (argument_list
    .
    (argument
      (literal
        (raw_string_literal) @injection.content))))
  (#any-of? @_name "compile_opt" "regex_base" "regex_opt")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(string_interpolation) @injection.word
