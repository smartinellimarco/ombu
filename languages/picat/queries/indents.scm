; From Helix (MPL-2.0).

[
  (action_rule)
  (array_expression)
  (do_statement)
  (foreach_statement)
  (function_fact)
  (function_rule)
  (if_statement)
  (list_expression)
  (nonbacktrackable_predicate_rule)
  (predicate_fact)
  (predicate_rule)
  (while_statement)
] @indent

[
  "else"
  "elseif"
  "end"
] @outdent

(do_statement
  "while" @outdent)

; What is left open
(ERROR
  [
    "foreach"
    "if"
    "while"
  ] @opener) @indent @extend

(ERROR
  [
    ","
    ":-"
    ":="
    "="
    "=>"
  ] @indent @extend)

((comment) @opaque
  (#match? @opaque "^/[*]"))
