; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((preproc_arg) @injection.content
  (#set! injection.language "gdshader")
  (#set! injection.include-children))
