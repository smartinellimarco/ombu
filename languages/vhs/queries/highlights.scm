; From Helix (MPL-2.0).

(string) @string

((string) @string.special
  (#match? @string.special "^[A-Za-z]"))

(env
  .
  (string) @variable)

(source
  (string) @string.special.path)

(path) @string.special.path

(regex) @string.regexp

(json) @string

(float) @constant.numeric.float

(integer) @constant.numeric.integer

((float) @constant.numeric.integer
  (#match? @constant.numeric.integer "^\\d+$"))

(time) @constant.numeric

(boolean) @constant.builtin.boolean

; Keys that are pressed
[
  (alt)
  (control)
  (shift)
  "Backspace"
  "Down"
  "Enter"
  "Escape"
  "Left"
  "PageDown"
  "PageUp"
  "Right"
  "Space"
  "Tab"
  "Up"
] @function.builtin

[
  "Copy"
  "Env"
  "Hide"
  "Output"
  "Paste"
  "Require"
  "Set"
  "Show"
  "Sleep"
  "Type"
  "Wait"
] @keyword

"Source" @keyword.control.import

[
  "BorderRadius"
  "CursorBlink"
  "FontFamily"
  "FontSize"
  "Framerate"
  "Height"
  "LetterSpacing"
  "LineHeight"
  "LoopOffset"
  "Margin"
  "MarginFill"
  "Padding"
  "PlaybackSpeed"
  "Shell"
  "Theme"
  "TypingSpeed"
  "Width"
  "WindowBar"
  "WindowBarSize"
] @variable.other.member

(waitOn) @variable.parameter

"%" @type

"@" @operator

(comment) @comment.line
