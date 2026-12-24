; From nvim-treesitter (Apache-2.0).

((comment) @injection.content
  (#set! injection.language "comment"))

; `%%if (a) {`, some lines of the language and `%%}`
((c_code) @injection.content
  (#set! injection.language "c")
  (#set! injection.combined "block"))

((preproc_def
  value: (preproc_arg) @injection.content)
  (#set! injection.language "c"))

((preproc_function_def
  value: (preproc_arg) @injection.content)
  (#set! injection.language "c"))
