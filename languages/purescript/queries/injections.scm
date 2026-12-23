; From Helix (MPL-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^-- [|]")
  (#offset! @injection.content 0 4 0 0)
  (#set! injection.language "markdown")
  (#set! injection.combined "lines"))
