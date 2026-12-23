(chunk
  (code) @function.inside) @function.around

(options
  ((option
    value: (_) @parameter.inside)
    .
    ","? @parameter.around) @parameter.around)
