; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))
((text) @injection.content
 (#set! injection.language "html")
 (#set! injection.combined))

((function_call
  function: (identifier) @_function
  arguments: (argument_list
    .
    (interpreted_string_literal) @injection.content))
  (#eq? @_function "printf")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "go-format-string"))
