; From Helix (MPL-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What a template puts in on a line of its own is no name here
((document)
  (#set! injection.alone "break"))
