(subprogram_definition
  (sequential_block)? @function.inside) @function.around

(process_statement
  (sequential_block)? @function.inside) @function.around

(entity_declaration) @class.around

(architecture_definition
  (concurrent_block)? @class.inside) @class.around

(package_declaration) @class.around

(package_definition) @class.around

(component_declaration) @class.around

(type_declaration
  (record_type_definition) @class.inside) @class.around

(interface_list
  ((_) @parameter.inside
    .
    ";"? @parameter.around) @parameter.around)

(association_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(element_declaration) @entry.inside @entry.around

(enumeration_type_definition
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
