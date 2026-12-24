; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; <<~SQL ... SQL
((heredoc_body
  (heredoc_content) @injection.content
  (heredoc_end) @injection.language)
  (#not-match? @injection.language "^\\s*(.|HELP)$")
  (#set! injection.combined "parent"))

((regex
  [
    (escape_sequence)
    (string_content)
  ] @injection.content)
  (#set! injection.combined "parent")
  (#set! injection.language "regex"))

((subshell
  (string_content) @injection.content)
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

((call
  !receiver
  method: (identifier) @_method
  arguments: (argument_list
    .
    (string
      (string_content) @injection.content)
    .))
  (#any-of? @_method "exec" "spawn" "system")
  (#set! injection.language "bash")
  (#set! injection.combined "parent"))

; format("%d", n)
((call
  method: (identifier) @_name
  arguments: (argument_list
    .
    (string
      (string_content) @injection.content)))
  (#any-of? @_name "format" "printf" "sprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; "%d" % n
((binary
  left: (string
    (string_content) @injection.content)
  operator: "%")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))

; What is put in reads as a word
(interpolation) @injection.word

; What a template puts in can be the name of a class: `class <%= name %>Test`
((program)
  (#set! injection.word "capital"))
