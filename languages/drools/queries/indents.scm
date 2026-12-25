; inherits: java

[
  (accumulate_block)
  (collection)
  (conditions)
  (consequence)
  (function_declaration)
  (group_condition)
  (modify_statement)
  (path_step)
  (query_declaration)
  (rule_declaration)
  (template)
  (type_declaration)
] @indent

[
  (conditions)
  (consequence)
] @extend

"end" @outdent

; What is half written
(ERROR
  [
    "declare"
    "query"
    "rule"
    "then"
    "when"
  ] @indent @extend)

; What is left open
(ERROR
  [
    "function"
    "query"
    "rule"
  ] @opener) @indent @extend
