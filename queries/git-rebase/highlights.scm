; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(command) @keyword

((command) @function
  (#any-of? @function "l" "label" "reset" "t" "u" "update-ref"))

((command) @attribute
  (#any-of? @attribute "f" "fixup"))

((operation
  (command) @_command
  (label) @constant)
  (#not-any-of? @_command "l" "label" "reset" "t" "u" "update-ref"))

((operation
  (command) @_command
  (label) @label)
  (#any-of? @_command "l" "label" "reset" "t" "u" "update-ref"))

; `merge -C <commit> <label>`
((operation
  (command) @_command
  (label)
  .
  (label) @label)
  (#any-of? @_command "m" "merge"))

(message) @string

(option) @operator
