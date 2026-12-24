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
  (#not-any-of? @injection.language "EOF" "EOS" "HELP" "HEREDOC" "STR" "STRING" "TEXT")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
