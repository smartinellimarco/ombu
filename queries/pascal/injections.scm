; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((asmBody) @injection.content
  (#set! injection.language "nasm")
  (#set! injection.include-children))
