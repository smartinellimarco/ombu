(struct) @class.around

(enum) @class.around

(interface) @class.around

(group) @class.around

(union) @class.around

(method) @function.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(named_return_types
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(generic_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(annotation_targets
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(field) @entry.inside @entry.around

(union_field) @entry.inside @entry.around

(enum_field) @entry.inside @entry.around

(const_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
