; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((doc_comment) @injection.content
  (#set! injection.language "markdown")
  (#set! injection.combined "lines")
  (#offset! @injection.content 0 3 0 0))

; A command is one, with holes where the values go
((command
  (command_content) @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "bash"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word
