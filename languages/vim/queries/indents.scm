[
  (augroup_statement)
  (dictionary)
  (for_loop)
  (function_definition)
  (if_statement)
  (list)
  (try_statement)
  (while_loop)
] @indent

[
  "endfor"
  "endfunction"
  "endif"
  "endtry"
  "endwhile"
  "}"
  "]"
  (catch_clause)
  (else_clause)
  (elseif_clause)
  (finally_clause)
] @outdent

(augroup_statement
  (augroup_name)
  "augroup" @outdent)

(heredoc) @opaque
