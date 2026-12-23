(function_or_value_defn
  (function_declaration_left)
  body: (_) @function.inside) @function.around

(member_defn
  (method_or_prop_defn
    "="
    .
    (_) @function.inside)) @function.around

(fun_expression
  "->"
  .
  (_) @function.inside) @function.around

(type_definition) @class.around

(type_definition
  (_
    block: (_) @class.inside))

(argument_patterns
  (_) @parameter.inside @parameter.around)

(rule
  block: (_) @entry.inside) @entry.around

(union_type_case) @entry.inside @entry.around

(record_field) @entry.inside @entry.around

(field_initializer
  value: (_) @entry.inside) @entry.around

(list_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

[
  (line_comment)
  (block_comment)
  (xml_doc)
] @comment.inside

(line_comment)+ @comment.around

(xml_doc)+ @comment.around

(block_comment) @comment.around
