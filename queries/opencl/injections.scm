; From Helix (MPL-2.0).

((comment) @injection.content
 (#set! injection.language "comment"))

((preproc_arg) @injection.content
 (#set! injection.language "opencl")
 (#set! injection.include-children))
