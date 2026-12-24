; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

([
  (regexp
    "regexp"
    .
    (simple_word)*
    .
    (braced_word_simple) @injection.content)
  (regsub
    "regsub"
    .
    (simple_word)*
    .
    (braced_word_simple) @injection.content)
]
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "regex"))

; critcl::ccode { … }
((command
  name: (simple_word) @_name
  arguments: (word_list
    (braced_word_simple) @injection.content
    .))
  (#any-of? @_name "critcl::ccode" "critcl::ccommand" "critcl::cinit" "critcl::code" "critcl::cproc")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.include-children)
  (#set! injection.language "c"))
