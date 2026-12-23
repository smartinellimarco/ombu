; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((predicate
  name: (identifier) @_name
  parameters: (parameters
    (string
      (string_content) @injection.content)))
  (#any-of? @_name
    "any-match" "any-not-match" "any-vim-match" "match" "not-match" "not-vim-match" "vim-match")
  (#set! injection.include-children)
  (#set! injection.language "regex"))

((predicate
  name: (identifier) @_name
  parameters: (parameters
    (string
      (string_content) @injection.content)))
  (#any-of? @_name "any-lua-match" "lua-match" "not-lua-match")
  (#set! injection.include-children)
  (#set! injection.language "luap"))

((predicate
  name: (identifier) @_name
  parameters: (parameters
    (string
      (string_content) @injection.content)
    .
    (string)
    .))
  (#any-of? @_name "gsub" "not-gsub")
  (#set! injection.include-children)
  (#set! injection.language "luap"))
