; inherits: ecma,_jsx

; /*:: type A = B */ and a /*: A */ are of Flow in code that runs as it is
((comment) @injection.content
  (#match? @injection.content "^/\\*\\s*::[^:]")
  (#offset! @injection.content 0 4 0 -2)
  (#set! injection.language "flow"))

((comment) @injection.content
  (#match? @injection.content "^/\\*:[^:]")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "flow"))

((comment) @injection.content
  (#match? @injection.content "^/\\*:::")
  (#offset! @injection.content 0 4 0 -2)
  (#set! injection.language "flow"))
