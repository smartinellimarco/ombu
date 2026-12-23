; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (function_declaration)
  (task_declaration)
] @function.around

[
  (function_body_declaration
    ";"
    .
    (_) @function.inside
    .
    (_)* @function.inside
    .
    "endfunction")
  (task_body_declaration
    ";"
    .
    (_) @function.inside
    .
    (_)* @function.inside
    .
    "endtask")
]

(always_construct
  (_) @function.inside
  .) @function.around

(initial_construct
  (_) @function.inside) @function.around

[
  (class_declaration)
  (interface_declaration)
  (module_declaration)
  (package_declaration)
  (program_declaration)
] @class.around

(class_declaration
  ";"
  .
  (_)+ @class.inside
  .
  "endclass")

(module_declaration
  (module_ansi_header)
  .
  (_)+ @class.inside
  .
  "endmodule")

(package_declaration
  ";"
  .
  (_)+ @class.inside
  .
  "endpackage")

(interface_declaration
  (interface_ansi_header)
  .
  (_)+ @class.inside
  .
  "endinterface")

(list_of_actual_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_of_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_of_port_connections
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_of_port_declarations
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_of_parameter_value_assignments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_port_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(tf_port_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(assignment_pattern
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(concatenation
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(case_item
  (statement_or_null) @entry.inside) @entry.around

(struct_union_member) @entry.inside @entry.around

(data_type
  "{"
  ((enum_name_declaration) @entry.inside
    .
    ","? @entry.around) @entry.around)

(one_line_comment) @comment.inside

(one_line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
