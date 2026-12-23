; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((diff) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "diff"))

((rebase_command) @injection.content
  (#set! injection.include-children)
  (#set! injection.language "git-rebase"))
