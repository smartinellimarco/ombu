(class_definition
  (block
    "{"
    .
    (_)* @class.inside
    "}")) @class.around

[
  (function_definition
    (block
      "{"
      .
      (_)* @function.inside
      "}"))
  (method_definition
    (block
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

(function_call
  argument: (_) @parameter.inside @parameter.around
  .
  ","? @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
