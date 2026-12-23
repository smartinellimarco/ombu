; inherits: c,_cpp
; From nvim-treesitter (Apache-2.0).

[
  "__device__"
  "__forceinline__"
  "__global__"
  "__host__"
  "__launch_bounds__"
  "__noinline__"
  "__tile__"
  "__tile_global__"
] @keyword.storage.modifier

((identifier) @variable.builtin
  (#any-of? @variable.builtin "blockDim" "blockIdx" "gridDim" "threadIdx" "warpSize"))

((type_identifier) @type.builtin
  (#match? @type.builtin
    "^((u?(char|short|int|long|longlong)|float|double)[1-4]|dim3|CU[a-z]\\w*|cudaError_t)$"))

(lambda_specifier) @keyword.storage.modifier

[
  "export"
  "import"
  "module"
] @keyword.control.import

"^^" @operator

[
  "[:"
  ":]"
] @punctuation.bracket

(kernel_call_syntax
  [
    "<<<"
    ">>>"
  ] @punctuation.bracket)
