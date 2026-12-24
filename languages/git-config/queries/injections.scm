; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((variable
  (name) @_name
  value: (string) @injection.content)
  (#any-of? @_name "wordRegex" "wordregex" "xfuncname")
  (#set! injection.language "regex"))

; What git runs in a shell
((variable
  (name) @_name
  value: (string) @injection.content)
  (#any-of? @_name
    "clean" "cmd" "command" "diffFilter" "difffilter" "pager" "process" "sendmailCmd" "sendmailcmd" "smudge"
    "textconv")
  (#set! injection.language "bash"))

((section
  (section_header
    (section_name) @_section)
  (variable
    value: (string) @injection.content))
  (#eq? @_section "pager")
  (#set! injection.language "bash"))

; An alias is a command of the shell when it starts with a `!`
((section
  (section_header
    (section_name) @_section)
  (variable
    value: (string
      .
      (shell_command)) @injection.content))
  (#eq? @_section "alias")
  (#match? @injection.content "^!")
  (#offset! @injection.content 0 1 0 0)
  (#set! injection.language "bash"))

((section
  (section_header
    (section_name) @_section)
  (variable
    value: (string
      "\""
      .
      (shell_command)) @injection.content))
  (#eq? @_section "alias")
  (#match? @injection.content "^\"!")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "bash"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
