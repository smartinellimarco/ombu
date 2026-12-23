(key_binding
  [
    (function_name)
    (macro)
  ] @entry.inside) @entry.around

(variable_setting
  [
    (bell_value)
    (bool_value)
    (edit_mode_value)
    (keymap_value)
    (number_value)
    (string_value)
  ] @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
