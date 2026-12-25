[
  (add_instruction)
  (arg_instruction)
  (cmd_instruction)
  (copy_instruction)
  (entrypoint_instruction)
  (env_instruction)
  (expose_instruction)
  (from_instruction)
  (healthcheck_instruction)
  (label_instruction)
  (run_instruction)
  (shell_instruction)
  (volume_instruction)
  (json_string_array)
] @indent

"]" @outdent

; A heredoc says how its lines go
(heredoc_block) @opaque

; In a command, the shell says
((line_continuation) @join
  (#not-has-parent? @join "shell_command"))
