; From nvim-treesitter (Apache-2.0).

((comment_content) @injection.content
  (#set! injection.language "comment"))

((shell_command) @injection.content
  (#set! injection.language "bash"))

((cmd_system
  "cmd" @_command
  (string_literal) @injection.content)
  (#eq? @_command "system")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((function
  name: (identifier) @_name
  parameters: (parameter_list
    (string_literal) @injection.content))
  (#eq? @_name "system")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((command_substitution) @injection.content
  (#match? @injection.content "^`[^`]+`$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
