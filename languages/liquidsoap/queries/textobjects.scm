(def
  arguments: (_)
  (definition) @function.inside) @function.around

(anonymous_function
  "->"
  (_) @function.inside) @function.around

(simple_fun
  "{"
  (_)+ @function.inside) @function.around

(arglist
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(app
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(method_app
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record
  ((record_entry
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
