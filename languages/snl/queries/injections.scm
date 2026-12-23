; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

((c_code) @injection.content
  (#set! injection.language "c"))

((preproc_def
  value: (preproc_arg) @injection.content)
  (#set! injection.language "c"))

((preproc_function_def
  value: (preproc_arg) @injection.content)
  (#set! injection.language "c"))
