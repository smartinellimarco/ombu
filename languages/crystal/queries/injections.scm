; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((regex
  (literal_content) @injection.content)
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

((command
  (literal_content) @injection.content)
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

; The language of a heredoc is its end: <<-SQL
((heredoc_body
  (literal_content) @injection.content
  (heredoc_end) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word

; What a macro writes is Crystal, and the ones of a definition are one text
((macro_content) @injection.content
  (#set! injection.language "crystal")
  (#set! injection.combined "macro_def"))

[
  (macro_expression)
  (macro_var)
] @injection.word
