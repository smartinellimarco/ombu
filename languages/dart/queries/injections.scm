; From Helix (MPL-2.0).

([
  (comment)
  (documentation_comment)
] @injection.content
  (#set! injection.language "comment"))

((documentation_comment) @injection.content
  (#match? @injection.content "^///")
  (#offset! @injection.content 0 3 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))

(((identifier) @_class
  .
  (selector
    (argument_part
      (arguments
        .
        (argument
          (string_literal) @injection.content)))))
  (#eq? @_class "RegExp")
  (#match? @injection.content "^r")
  (#offset! @injection.content 0 2 0 -1)
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))
