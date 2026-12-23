; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(line_continuation) @constant.character.escape

; Options
[
  (color_option_name)
  (option_name)
] @variable.other.member

(include
  (option_name) @keyword.control.import)

[
  "map"
  "mouse_map"
] @keyword

; Actions
[
  (action_name)
  (generic_action)
  "set_colors"
] @function.builtin

(flag) @variable.parameter

(launch_watcher
  [
    "--watcher"
    "-w"
  ] @variable.parameter)

; Keys: ctrl+a>f1
[
  (key_sequence)
  (keys)
  (mouse_sequence)
] @operator

[
  (key)
  (special)
  (function)
] @constant

[
  (alt)
  (ctrl)
  (down)
  (left)
  (middle)
  (mouse_button)
  (right)
  (shift)
  (super)
  (up)
] @constant.builtin

((special) @constant.builtin
  (#eq? @constant.builtin "kitty_mod"))

; Values
[
  (constant)
  (font_feature)
  (os_window_class)
  (pattern)
  (remote_action)
  (string)
  (title)
] @string

(path) @string.special.path

(include
  glob: (pattern) @string.regexp)

(include
  environment_variable: (string) @string.regexp)

(filter_element
  (pattern) @string.regexp)

(open_url
  value: (string) @string.special.url)

; Actions of the one who writes it
(action_alias
  name: (constant) @function)

(aliased_action
  name: (string) @function)

(boolean) @constant.builtin.boolean

[
  (alpha)
  (label)
  (number)
] @constant.numeric

(show_kitty_doc
  value: (label) @string)

[
  "%"
  "pt"
  "px"
  "ratio"
  (time_suffix)
] @type

(initial_window_size
  "c" @type)

(color) @constant.builtin

((color) @constant.numeric
  (#match? @constant.numeric "^#"))

; A word of a list the option has
[
  (clear_target)
  (click_action)
  (clipboard_action)
  (cursor)
  (detach_into)
  (direction)
  (ease_step_position)
  (filter_element_type)
  (focus_policy)
  (font_modification_type)
  (kitty_shell_open_as)
  (launch_type_value)
  (layer)
  (layout)
  (layout_type)
  (ligature_disabled)
  (ligature_target)
  (logo_position)
  (marker_type)
  (mouse_event)
  (mouse_mode)
  (mouse_selection_type)
  (notification_action)
  (notification_time)
  (os_window)
  (output_name)
  (paste_action)
  (pointer)
  (shell_feature)
  (signal_name)
  (source_strategy)
  (spacing_type)
  (stdin_source)
  (window_layout)
  (window_location)
  (window_state)
  "@selection"
  "all"
  "ignore-shell"
] @constant.builtin

(clear_terminal
  action: (constant) @constant.builtin)

(composition_value
  (constant) @constant.builtin)

(ease
  (constant) @constant.builtin)

(font_features
  .
  (option_name)
  .
  (constant) @constant.builtin
  .)

(keyboard_mode
  (constant) @constant.builtin)

(titlebar_color
  (constant) @constant.builtin)

(undercurl_style
  [
    (constant)
    "-"
  ] @constant.builtin)

(scrollbar
  value: (constant) @constant.builtin)

(confirm_os_window_close
  (constant) @constant.builtin)

[
  "cubic-bezier"
  "steps"
] @function.builtin

(boolean_operator) @keyword.operator

; name=value
(font_property
  name: (string) @variable.parameter)

(layout_option
  name: (constant) @variable.parameter)

(env
  variable: (string) @variable)

(launch_env
  variable: (string) @variable)

(launch_env
  value: (variable) @string)

(launch_var
  variable: (string) @variable)

(launch_var
  value: (variable) @string)

; Modes of the keyboard
(mode
  mode: (constant) @label)

(new_mode
  mode: (constant) @label)

; Signs
[
  (font_change_sign)
  "="
  "@"
] @operator

[
  (separator)
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

; tall:bias=50
(layout_options) @variable.parameter

(ease) @function.builtin
