; From Helix (MPL-2.0).

; `if`, `for`, `goto`, `call` and `exit` have no node of their own
(if_stmt) @keyword.control.conditional

(else_clause) @keyword.control.conditional

(for_stmt) @keyword.control.repeat

[
  (call_stmt)
  (exit_stmt)
  (goto_stmt)
] @keyword.control

[
  (echo_off)
  (endlocal_stmt)
  (setlocal_stmt)
] @keyword.directive

[
  (parenthesized)
  (cmd)
  (redirect_stmt)
  (pipe_stmt)
  (cond_exec)
] @none

(set_keyword) @keyword.storage.type

(command_name) @function

[
  (argument_value)
  (assignment_literal)
  (for_set_literal)
] @string

(string) @string

(arithmetic_expression) @string.special

((variable_assignment
  (assignment_value
    (assignment_literal) @constant.numeric))
  (#match? @constant.numeric "^[0-9]+$"))

[
  (command_option)
  (for_options)
  (if_option)
  (set_option)
] @variable.parameter

[
  (variable_name)
  (variable_reference)
] @variable

(for_variable) @variable.parameter

((variable_reference) @variable.builtin
  (#match? @variable.builtin "^(?i)[%!](cd|cmdcmdline|cmdextversion|date|errorlevel|highestnumanodenumber|random|time)[%!]$"
))

((variable_reference) @variable.parameter
  (#match? @variable.parameter "^%[~0-9*]"))

(label) @label

(integer) @constant.numeric.integer

[
  (comparison_op)
  (fd_redirect)
  (redirect_op)
] @operator

(redirect_target) @string.special.path

[
  "&"
  "&&"
  "|"
  "||"
] @operator

"=" @operator

[
  "("
  ")"
] @punctuation.bracket

[
  "\""
  "^\""
] @string

(comment) @comment.line
