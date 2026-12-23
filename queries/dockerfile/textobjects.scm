; From Helix (MPL-2.0).

(run_instruction
  [
    (json_string_array)
    (shell_command)
  ] @function.inside) @function.around

(cmd_instruction
  (_) @function.inside) @function.around

(entrypoint_instruction
  (_) @function.inside) @function.around

(json_string_array
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(env_pair
  value: (_) @entry.inside) @entry.around

(label_pair
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
