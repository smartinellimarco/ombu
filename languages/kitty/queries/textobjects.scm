[
  (keyboard_shortcut
    action: (_) @function.inside)
  (mouse_shortcut
    action: (_) @function.inside)
  (action_alias
    action: (_) @function.inside)
] @function.around

(configuration_file
  (_
    .
    [
      (color_option_name)
      (option_name)
    ]
    .
    (_)+ @entry.inside) @entry.around)

[
  (keyboard_shortcut
    action: (_) @entry.inside)
  (mouse_shortcut
    action: (_) @entry.inside)
] @entry.around

(comment) @comment.inside

(comment)+ @comment.around
