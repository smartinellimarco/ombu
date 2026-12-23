((comment) @injection.content
  (#set! injection.language "comment"))

((comment) @injection.content
  (#match? @injection.content "^/[*][*][^*/]")
  (#set! injection.language "jsdoc"))

((regex_pattern) @injection.content
  (#set! injection.language "regex"))

; The branches the tree leaves out
((preprocessor_text) @injection.content
  (#set! injection.language "haxe"))
