; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((regex_pattern) @injection.content
  (#set! injection.language "regex"))

; $1 ~ "a+"
((binary_exp
  operator: [
    "!~"
    "~"
  ]
  right: (string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

; "ls" | getline
((piped_io_exp
  command: (string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((piped_io_statement
  command: (string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((func_call
  name: (identifier) @_name
  (args
    .
    (string) @injection.content))
  (#eq? @_name "system")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((printf_statement
  (exp_list
    .
    (string) @injection.content))
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "printf"))

((func_call
  "sprintf"
  (args
    .
    (string) @injection.content))
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "printf"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
