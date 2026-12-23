; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((cmd
  (command_name) @_command
  (argument_list
    (string) @injection.content))
  (#match? @_command "^(?i)findstr$")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))
