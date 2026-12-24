(function_definition
  body: (block
    "{"
    .
    (_)* @function.inside
    "}")) @function.around

[
  (class_definition
    body: (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (interface_definition
    body: (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
] @class.around

(parameters
  ((_) @parameter.inside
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

(comment) @comment.inside

(comment)+ @comment.around
