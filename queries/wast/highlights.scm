; inherits: wat
; From Helix (MPL-2.0).

[
  "assert_exhaustion"
  "assert_invalid"
  "assert_malformed"
  "assert_return"
  "assert_return_arithmetic_nan"
  "assert_return_canonical_nan"
  "assert_trap"
  "assert_unlinkable"
] @function.builtin

[
  "binary"
  "get"
  "input"
  "invoke"
  "output"
  "quote"
  "register"
  "script"
] @keyword

[
  (literal_nan_arithmetic)
  (literal_nan_canonical)
] @constant.numeric.float

[
  (action_get
    (identifier) @namespace)
  (action_invoke
    (identifier) @namespace)
]
