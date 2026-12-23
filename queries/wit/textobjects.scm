(interface_item
  (body) @class.inside) @class.around

(world_item
  (body) @class.inside) @class.around

(record_item
  (body) @class.inside) @class.around

(resource_item
  (body)? @class.inside) @class.around

(flags_items
  (body) @class.inside) @class.around

(variant_items
  (body) @class.inside) @class.around

(enum_items
  (body) @class.inside) @class.around

(func_item) @function.around

(resource_method) @function.around

(param_list
  ((named_type) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(body
  ([
    (enum_case)
    (flags_field)
    (record_field)
    (variant_case)
  ] @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
