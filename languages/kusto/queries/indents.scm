[
  (command)
  (datatable)
  (dynamic)
  (external_data)
  (let_statement)
  (operator)
  (step)
] @indent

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
