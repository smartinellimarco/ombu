; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; 2020-01-01 query "name" "SELECT account"
((query
  query: (string) @injection.content)
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "sql"))
