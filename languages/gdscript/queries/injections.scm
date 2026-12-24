; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((attribute
  (_) @_type
  (attribute_call
    (identifier) @_name
    (arguments
      .
      (string) @injection.content)))
  (#eq? @_type "RegEx")
  (#eq? @_name "create_from_string")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
