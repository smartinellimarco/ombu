; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((statement
  (statement_keyword
    "description")
  (argument
    [
      (string
        (string_fragment) @injection.content)
      (string_concatenation
        (string
          (string_fragment) @injection.content))
    ]))
  (#set! injection.language "comment")
  (#set! injection.combined "parent"))

((statement
  (statement_keyword
    "pattern")
  (argument
    [
      (string
        (string_fragment) @injection.content)
      (string_concatenation
        (string
          (string_fragment) @injection.content))
    ]))
  (#set! injection.language "regex")
  (#set! injection.combined "parent"))

; Between single quotes there are no escapes, and no node
((statement
  (statement_keyword
    "pattern")
  (argument
    [
      (string
        "'") @injection.content
      (string_concatenation
        (string
          "'") @injection.content)
    ]))
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
