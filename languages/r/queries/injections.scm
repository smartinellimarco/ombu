; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; sprintf("%d", n)
((call
  function: (identifier) @_name
  arguments: (arguments
    .
    (argument
      (string
        (string_content) @injection.content))))
  (#any-of? @_name "gettextf" "sprintf")
  (#set! injection.language "printf")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
