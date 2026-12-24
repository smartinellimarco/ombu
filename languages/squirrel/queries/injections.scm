; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((verbatim_string) @injection.content
  (#match? @injection.content "^@\"\\s*<(!DOCTYPE )?html")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "html"))

((call_expression
  function: (identifier) @_function
  (call_args
    .
    (string
      (string_content) @injection.content)))
  (#eq? @_function "regexp")
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
