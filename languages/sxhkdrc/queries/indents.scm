(binding
  (hotkey) @anchor
  [
    (command)
    (command_sync_prefix)
  ] @indent)

; The rest of a command is one level further in
(command) @indent

((command) @extend
  (#match? @extend "\\\\\\s*$"))

; A hotkey with no command yet
[
  (ERROR)
  (hotkey)
] @indent @extend
