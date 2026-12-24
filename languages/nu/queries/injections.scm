; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((_
  opr: [
    "!~"
    "=~"
    "like"
    "not-like"
  ]
  rhs: (_
    (string_content) @injection.content))
  (#set! injection.language "regex"))

((command
  head: (cmd_identifier) @_command
  flag: (_
    name: (_) @_flag)
  .
  arg: (_
    (string_content) @injection.content))
  (#any-of? @_command "find" "parse" "split" "str")
  (#any-of? @_flag "r" "regex")
  (#set! injection.language "regex"))

((command
  head: (cmd_identifier) @_command
  flag: (_
    name: (_) @_flag)
  .
  arg: (_
    (string_content) @injection.content))
  (#eq? @_command "nu")
  (#any-of? @_flag "c" "commands" "e" "execute")
  (#set! injection.language "nu"))

((command
  head: (cmd_identifier) @_command
  flag: (_
    name: (_) @_flag)
  .
  arg: (_
    (string_content) @injection.content))
  (#any-of? @_command "bash" "sh")
  (#eq? @_flag "c")
  (#set! injection.language "bash"))

((command
  head: (cmd_identifier) @_command
  flag: (_
    name: (_) @_flag)
  .
  arg: (_
    (string_content) @injection.content))
  (#eq? @_command "fish")
  (#eq? @_flag "c")
  (#set! injection.language "fish"))

((command
  head: (cmd_identifier) @_command
  .
  arg: (_
    (string_content) @injection.content))
  (#any-of? @_command "jaq" "jq")
  (#set! injection.language "jq"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
