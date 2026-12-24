; inherits: c

([
  (preproc_def
    value: (preproc_arg) @injection.content)
  (preproc_function_def
    value: (preproc_arg) @injection.content)
]
  (#set! injection.language "opencl")
  (#set! injection.include-children))
