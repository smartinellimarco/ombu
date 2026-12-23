[
  (class_def)
  (code_block)
  (collection)
  (function_block)
  (indexed_collection)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

; `if (a)` has its first parenthesis out of the arguments
[
  (function_call
    "(")
  (parameter_call_list
    "(")
] @rainbow.scope
