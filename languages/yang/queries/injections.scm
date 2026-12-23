; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((statement
  (statement_keyword
    "description")
  (argument
    (string
      (string_fragment) @injection.content)))
  (#set! injection.language "comment"))

((statement
  (statement_keyword
    "pattern")
  (argument
    (string) @injection.content))
  (#set! injection.language "regex")
  (#set! injection.include-children)
  (#offset! @injection.content 0 1 0 -1))
