(decl) @indent

[
  (process_function_call)
  (process_output)
  (pterm_function_call)
  (term_function_call)
] @indent

(source_file
  "process" @indent @extend)

(ERROR
  "=" @indent @extend)

")" @outdent

(comment) @opaque
