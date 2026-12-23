(lambda) @function.around

(schema_statement
  body: (_) @class.inside) @class.around

(protocol_statement
  body: (_) @class.inside) @class.around

(mixin_statement
  body: (_) @class.inside) @class.around

(rule_statement
  body: (_) @class.inside) @class.around

(parameter) @parameter.inside @parameter.around

(arguments
  (_) @parameter.inside @parameter.around)

(entry
  value: (_) @entry.inside) @entry.around

(attribute
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
