(function_declaration
  body: (block
    _+ @function.inside)?) @function.around

(function_expression
  body: (block
    _+ @function.inside)?) @function.around

(class_declaration
  body: (class_body
    _+ @class.inside)?) @class.around

(interface_declaration
  body: (interface_body
    _+ @class.inside)?) @class.around

(enum_declaration
  body: (enum_body
    _+ @class.inside)?) @class.around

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

(object
  ((pair
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(enum_member) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
