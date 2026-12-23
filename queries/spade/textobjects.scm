(unit_definition
  (block) @function.inside) @function.around

[
  (enum_definition
    (enum_body) @class.inside)
  (struct_definition
    (braced_parameter_list) @class.inside)
] @class.around

[
  (impl)
  (trait)
] @class.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(generic_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around

(doc_comment) @comment.inside

(doc_comment)+ @comment.around
