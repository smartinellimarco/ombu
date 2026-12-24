; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

([
  (line_comment)
  (block_comment)
] @injection.content
  (#set! injection.language "comment"))

((hash_line) @injection.content
  (#match? @injection.content "^#\\s*(include\\s*[\"<]|if\\s+!?defined|else$|(define|endif|error|ifdef|ifndef|line|pragma|undef)\\b)")
  (#set! injection.language "c")
  (#set! injection.combined))

; In a `.js.v` the rest are lines of JavaScript
((source_file
  (hash_statement
    (hash_line) @injection.content))
  (#not-match? @injection.content "^#\\s*(if\\s+!?defined|else$|(define|endif|error|flag|ifdef|ifndef|include|insert|line|pkgconfig|postinclude|pragma|preinclude|undef)\\b)")
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "javascript")
  (#set! injection.combined))

((block
  (hash_statement
    (hash_line) @injection.content))
  (#not-match? @injection.content "^#\\s*(if\\s+!?defined|else$|(define|endif|error|flag|ifdef|ifndef|include|insert|line|pkgconfig|postinclude|pragma|preinclude|undef)\\b)")
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "javascript")
  (#set! injection.combined "block"))

((call_expression
  function: (selector_expression
    field: (field_identifier) @_name)
  arguments: (argument_list
    .
    (raw_string_literal) @injection.content))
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
