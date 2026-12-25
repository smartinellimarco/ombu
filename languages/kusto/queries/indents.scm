[
  (arguments)
  (array)
  (block)
  (command)
  (command_group)
  (datatable)
  (dynamic)
  (external_data)
  (let_statement)
  (object)
  (operator)
  (parameters)
  (parenthesized_query)
  (schema)
  (step)
  (subquery)
  (values)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(string) @opaque

; What is left open
(ERROR
  [
    "="
    "extend"
    "project"
    "summarize"
    "where"
  ] @indent @extend)

(ERROR
  "," @extend)

(let_statement) @extend

(operator
  [
    "extend"
    "project"
    "summarize"
    "where"
  ] @indent @extend .)
