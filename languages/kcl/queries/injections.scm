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
