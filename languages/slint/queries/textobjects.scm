; From Helix (MPL-2.0).

(function_definition
  (imperative_block) @function.inside) @function.around

(callback_event
  (imperative_block) @function.inside) @function.around

(changed_event
  (imperative_block) @function.inside) @function.around

(component_definition
  (block) @class.inside) @class.around

(global_definition
  (global_block) @class.inside) @class.around

(struct_definition
  (struct_block) @class.inside) @class.around

(enum_definition
  (enum_block) @class.inside) @class.around

(function_definition
  arguments: ((typed_identifier) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(property_assignment
  value: (_) @entry.inside) @entry.around

(struct_field_definition) @entry.inside @entry.around

(anon_struct_assignment
  value: (_) @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(value_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
