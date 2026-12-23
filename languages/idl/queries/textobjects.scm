[
  (factory_dcl)
  (finder_dcl)
  (init_dcl)
  (op_dcl)
  (op_oneway_dcl)
] @function.around

(struct_def
  (member)+ @class.inside) @class.around

(except_dcl
  (member)+ @class.inside) @class.around

(union_def
  (case)+ @class.inside) @class.around

(interface_def
  (interface_body) @class.inside) @class.around

(component_def
  (component_body) @class.inside) @class.around

(home_dcl
  (home_body) @class.inside) @class.around

(value_def
  (value_element)+ @class.inside) @class.around

(event_def
  (value_element)+ @class.inside) @class.around

[
  (bitmask_dcl)
  (bitset_dcl)
  (enum_dcl)
  (event_abs_def)
  (value_abs_def)
] @class.around

[
  (parameter_dcls
    ((param_dcl) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (in_parameter_dcls
    ((in_param_dcl) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (init_param_dcls
    ((init_param_dcl) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (factory_param_dcls
    ((factory_param_dcl) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (annotation_appl_params
    ((annotation_appl_param) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
]

(enum_dcl
  ((enumerator) @entry.inside
    .
    ","? @entry.around) @entry.around)

(bitmask_dcl
  ((bit_value) @entry.inside
    .
    ","? @entry.around) @entry.around)

(member) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
