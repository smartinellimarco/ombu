; inherits: bash

; What an alias, an `eval` and a `trap` have is of zsh too
((command
  name: (command_name
    (word) @_command)
  argument: (concatenation
    (word)
    (raw_string) @injection.content))
  (#eq? @_command "alias")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "zsh"))

((command
  name: (command_name
    (word) @_command)
  argument: (concatenation
    (word)
    (string
      (string_content) @injection.content)))
  (#eq? @_command "alias")
  (#set! injection.language "zsh")
  (#set! injection.combined "parent"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (raw_string) @injection.content)
  (#any-of? @_command "eval" "trap")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "zsh"))

((command
  name: (command_name
    (word) @_command)
  .
  argument: (string
    (string_content) @injection.content))
  (#any-of? @_command "eval" "trap")
  (#set! injection.language "zsh")
  (#set! injection.combined "parent"))
