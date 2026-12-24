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

; What is left open
((ERROR
  "[" @anchor)
  .
  (line_continuation) @indent @extend)
