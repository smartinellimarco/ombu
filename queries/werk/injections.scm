((comment) @injection.content
  (#set! injection.language "comment"))

; What a recipe runs
((run
  (string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))

((shell
  (exp
    (string) @injection.content))
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "bash"))
