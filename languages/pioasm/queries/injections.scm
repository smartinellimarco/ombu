; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((code_block
  language: (language) @_language
  body: (code) @injection.content)
  (#eq? @_language "c-sdk")
  (#set! injection.language "c"))

((code_block
  language: (language) @_language
  body: (code) @injection.content)
  (#any-of? @_language "micropython" "python")
  (#set! injection.language "python"))

((code_block
  language: (language) @injection.language
  body: (code) @injection.content)
  (#any-of? @injection.language "go" "rust"))
