; From Helix (MPL-2.0).

((abstract_class_declaration
  body: (_) @class.inside) @class.around
  (#not-has-parent? @class.around "export_statement"))

(export_statement
  declaration: (abstract_class_declaration
    body: (_) @class.inside)) @class.around

((interface_declaration
  body: (_) @class.inside) @class.around
  (#not-has-parent? @class.around "export_statement"))

(export_statement
  declaration: (interface_declaration
    body: (_) @class.inside)) @class.around

((enum_declaration
  body: (_) @class.inside) @class.around
  (#not-has-parent? @class.around "export_statement"))

(export_statement
  declaration: (enum_declaration
    body: (_) @class.inside)) @class.around

(type_alias_declaration
  value: (_) @class.inside) @class.around

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(property_signature
  type: (type_annotation
    (_) @entry.inside)) @entry.around

(enum_body
  name: (_) @entry.inside @entry.around)

(enum_assignment
  value: (_) @entry.inside) @entry.around

(tuple_type
  (_) @entry.inside @entry.around)
