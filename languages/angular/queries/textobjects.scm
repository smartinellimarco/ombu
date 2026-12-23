; inherits: html

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arrow_function
  body: (_) @function.inside) @function.around

(arrow_function_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  ((pair
    value: (_) @entry.inside) @entry.around
    .
    ","? @entry.around))
