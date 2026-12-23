; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (ident)
  (symbol)
] @variable

((ident) @variable.builtin
  (#any-of? @variable.builtin "EWW_BATTERY"
    "EWW_CMD" "EWW_CONFIG_DIR" "EWW_CPU" "EWW_DISK" "EWW_EXECUTABLE" "EWW_NET" "EWW_RAM" "EWW_TEMPS"
    "EWW_TIME"))

(index) @variable.other.member

(json_object
  (simplexpr
    (ident) @variable.other.member))

(keyword) @attribute

(function_call
  name: (ident) @function)

; Literals
(string) @string

(string_fragment) @string

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(comment) @comment.line

; Widgets and definitions
(list
  .
  (symbol) @tag)

((list
  .
  (symbol) @tag.builtin)
  (#any-of? @tag.builtin "box"
    "button" "calendar" "centerbox" "checkbox" "circular-progress" "color-button" "color-chooser"
    "combo-box-text" "eventbox" "expander" "graph" "image" "input" "label" "literal" "overlay" "progress"
    "revealer" "scale" "scroll" "stack" "systray" "tooltip" "transform"))

((list
  .
  (symbol) @keyword)
  (#any-of? @keyword "children" "geometry" "struts"))

((list
  .
  (symbol) @keyword.storage.type)
  (#any-of? @keyword.storage.type "deflisten" "defpoll" "defvar" "defwidget" "defwindow"))

((list
  .
  (symbol) @keyword.control.import)
  (#eq? @keyword.control.import "include"))

((list
  .
  (symbol) @_define
  .
  (symbol) @type)
  (#any-of? @_define "defwidget" "defwindow"))

((list
  .
  (symbol) @_define
  (array
    (symbol) @variable.parameter))
  (#any-of? @_define "defwidget" "defwindow"))

(loop_widget
  [
    "for"
    "in"
  ] @keyword.control.repeat)

; Signs
[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "=="
  "=~"
  ">"
  ">="
  "?."
  "?:"
  "||"
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(string_interpolation
  [
    "${"
    "}"
  ] @punctuation.special)
