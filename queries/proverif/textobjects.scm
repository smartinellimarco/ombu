[
  (decl_process_macro
    (process) @function.inside)
  (function_macro_def
    (pterm) @function.inside)
] @function.around

(gterm_function_call
  name: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(process_function_call
  name: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(pterm_function_call
  name: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(term_function_call
  name: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
