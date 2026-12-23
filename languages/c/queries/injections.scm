; From Helix (MPL-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

([
  (preproc_def
    value: (preproc_arg) @injection.content)
  (preproc_function_def
    value: (preproc_arg) @injection.content)
]
  (#set! injection.language "c")
  (#set! injection.include-children))
