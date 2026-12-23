[
  (arithmetic_series)
  (class_def)
  (code_block)
  (collection ["(" "["])
  (function_block)
  (indexed_collection)
  (parameter_call_list "(")
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

; `if (a)` closes in its arguments the parenthesis that opens out of them
((function_call "(") @rainbow.scope
  (#set! rainbow.include-children))
