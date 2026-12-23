; From Helix (MPL-2.0).

[
  (constructor_declaration
    (block)? @function.inside)
  (creation_method_declaration
    (block)? @function.inside)
  (destructor_declaration
    (block)? @function.inside)
  (lambda_expression
    (block)? @function.inside)
  (local_function_declaration
    (block)? @function.inside)
  (method_declaration
    (block)? @function.inside)
] @function.around

[
  (class_declaration)
  (interface_declaration)
  (struct_declaration)
  (enum_declaration)
  (errordomain_declaration)
] @class.around

(class_declaration
  "{"
  .
  (_)+ @class.inside
  .
  "}")

(interface_declaration
  "{"
  .
  (_)+ @class.inside
  .
  "}")

(struct_declaration
  "{"
  .
  (_)+ @class.inside
  .
  "}")

([
  (creation_method_declaration
    ((parameter) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (method_declaration
    ((parameter) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (signal_declaration
    ((parameter) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (delegate_declaration
    ((parameter) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
])

[
  (method_call_expression
    ((argument) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (object_creation_expression
    ((argument) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
]

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (enum_value)
  (errorcode)
] @entry.inside @entry.around

(initializer
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(member_initializer
  (_) @entry.inside
  .) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
