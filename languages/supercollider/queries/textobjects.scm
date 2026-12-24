(class_definition
  body: (class_body
    "{"
    .
    (_)+ @class.inside
    "}")) @class.around

(class_extension
  body: (class_body
    "{"
    .
    (_)+ @class.inside
    "}")) @class.around

(method_definition
  body: (function
    [
      "#{"
      "{"
    ]
    .
    (_)+ @function.inside
    "}")) @function.around

((function
  [
    "#{"
    "{"
  ]
  .
  (_)+ @function.inside
  "}") @function.around
  (#not-has-parent? @function.around "method_definition"))

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(event
  ((entry) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
