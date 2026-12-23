; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

[
  "@import"
  "@theme"
] @keyword.control.import

"@media" @keyword.directive

; Widgets and their states
[
  (global_selector)
  (id_selector)
] @tag

(id_selector_view
  view: _ @attribute)

(id_selector_state
  state: _ @attribute)

(list_value
  (identifier) @tag)

; Properties
[
  (feature_name)
  (property_name)
] @variable.other.member

(reference_value
  name: (identifier) @variable.other.member)

(environ_value
  name: (identifier) @variable)

; Values
(string_value) @string

[
  (import_statement
    file: (string_value) @string.special.path)
  (theme_statement
    file: (string_value) @string.special.path)
  (url_image
    filename: (string_value) @string.special.path)
]

[
  (integer_value)
  "0"
] @constant.numeric.integer

(float_value) @constant.numeric.float

(hex_color) @constant.numeric

(boolean_value) @constant.builtin.boolean

[
  (cursor_value)
  (direction)
  (line_style_value)
  (orientation_value)
  (position_value)
  (text_style_value)
  (url_image_scale)
  "DMENU"
  "inherit"
] @constant.builtin

(named_color
  name: (identifier) @constant.builtin)

[
  (angle_unit)
  (float_distance_unit)
  (integer_distance_unit)
] @type

(percentage
  "%" @type)

[
  "calc"
  "cmyk"
  "env"
  "hsl"
  "hsla"
  "hwb"
  "hwba"
  "linear-gradient"
  "rgb"
  "rgba"
  "url"
  "var"
] @function.builtin

"to" @keyword

; Signs
(distance_op) @operator

((distance_op) @keyword.operator
  (#match? @keyword.operator "^[a-z]"))

(named_color
  "/" @operator)

(reference_value
  "@" @operator)

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(id_selector
  "#" @punctuation.delimiter)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(environ_value
  [
    "$"
    "{"
    "}"
  ] @punctuation.special)
