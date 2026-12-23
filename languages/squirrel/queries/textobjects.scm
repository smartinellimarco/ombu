(function_declaration
  ")"
  (_) @function.inside
  .) @function.around

(anonymous_function
  ")"
  (_) @function.inside
  .) @function.around

(lambda_expression
  ")"
  (_) @function.inside
  .) @function.around

(member_declaration
  "constructor"
  ")"
  (_) @function.inside
  .) @function.around

(class_declaration
  (member_declaration)+ @class.inside) @class.around

(class_expression
  (member_declaration)+ @class.inside) @class.around

[
  (class_declaration)
  (class_expression)
] @class.around

(enum_declaration) @class.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(table_slots
  ((table_slot
    [
      ":"
      "="
    ]
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
