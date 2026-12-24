[
  (args)
  (block)
  (exp_list)
  (grouping)
  (param_list)
  (switch_case)
  (switch_default)
] @indent

")" @outdent

(block
  "}" @outdent)

[
  (switch_case)
  (switch_default)
] @extend

[
  (break_statement)
  (exit_statement)
  (next_statement)
  (nextfile_statement)
  (return_statement)
] @extend.prevent-once

; What is left open
(ERROR
  "switch"
  "{" @opener .) @indent.none
