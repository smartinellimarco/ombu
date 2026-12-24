(function
  body: (block
    "{"
    _+ @function.inside
    "}")) @function.around

(function
  !body) @function.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(vector
  (_) @entry.inside
  .
  ","? @entry.around) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
