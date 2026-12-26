[
  (augroup_statement)
  (for_loop)
  (function_definition)
  (if_statement)
  (try_statement)
  (while_loop)
] @indent

[
  "endfor"
  "endif"
  "endtry"
  "endwhile"
  (catch_clause)
  (else_clause)
  (elseif_clause)
  (finally_clause)
] @outdent

(augroup_statement
  (augroup_name)
  "augroup" @outdent)

; What is left open
[
  (augroup_statement)
  (for_loop)
  (function_definition)
  (if_statement)
  (try_statement)
  (while_loop)
] @extend

[
  (augroup_statement
    (augroup_name)
    "augroup")
  (for_loop
    "endfor")
  (if_statement
    "endif")
  (try_statement
    "endtry")
  (while_loop
    "endwhile")
] @extend.prevent-once

(heredoc) @opaque

[
  (line_continuation)
  (line_continuation_comment)
] @continued.thrice
