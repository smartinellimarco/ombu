[
  (class
    body: (_
      "{"
      .
      (_)* @class.inside
      "}"))
  (enum
    body: (_
      "{"
      .
      (_)* @class.inside
      "}"))
  (enum_struct
    body: (_
      "{"
      .
      (_)* @class.inside
      "}"))
  (methodmap
    body: (_
      "{"
      .
      (_)* @class.inside
      "}"))
  (struct
    body: (_
      "{"
      .
      (_)* @class.inside
      "}"))
  (typeset
    "{"
    .
    (_)* @class.inside
    "}")
] @class.around

[
  (function_definition
    body: (block
      "{"
      .
      (_)* @function.inside
      "}"))
  (function_expression
    body: (block
      "{"
      .
      (_)* @function.inside
      "}"))
  (local_function
    body: (block
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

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

(enum_body
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
