([
  (block_comment)
  (comment)
] @injection.content
  (#set! injection.language "comment"))

((preproc_def
  value: (preproc_arg) @injection.content)
  (#set! injection.language "goasm"))
