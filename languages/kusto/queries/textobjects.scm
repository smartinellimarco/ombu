(let_statement
  value: (function
    body: (block
      .
      "{"
      _+ @function.inside
      "}"))) @function.around

(command
  (block
    .
    "{"
    _+ @function.inside
    "}")) @function.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  ((pair
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
