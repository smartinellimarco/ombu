; inherits: cpp

([
  (preproc_def
    value: (preproc_arg) @injection.content)
  (preproc_function_def
    value: (preproc_arg) @injection.content)
]
  (#set! injection.language "objcpp")
  (#set! injection.include-children))
