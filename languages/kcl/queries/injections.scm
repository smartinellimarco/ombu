((comment) @injection.content
  (#set! injection.language "comment"))

; regex.match("a", "^b$")
((call
  function: (selector
    value: (identifier) @_module)
  arguments: (arguments
    (_)
    .
    (string) @injection.content))
  (#eq? @_module "regex")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "regex"))

((pattern) @injection.content
  (#set! injection.language "regex"))

; `\"` is a `"` in what is of another language
((escape_sequence) @injection.escape
  (#match? @injection.escape "^\\\\[^a-zA-Z0-9\n]"))

; and a `\n` breaks its line
((escape_sequence) @injection.break
  (#match? @injection.break "^\\\\[nr]$"))
