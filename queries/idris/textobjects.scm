(function
  (rhs) @function.inside) @function.around

(exp_lambda
  (lambda_exp) @function.inside) @function.around

(data
  (data_body)? @class.inside) @class.around

(record
  (record_body)? @class.inside) @class.around

(interface
  (interface_body)? @class.inside) @class.around

(implementation
  (implementation_body)? @class.inside) @class.around

(patterns
  (_) @parameter.inside @parameter.around)

(alt) @entry.inside @entry.around

(record_field) @entry.inside @entry.around

((exp_list
  (_) @entry.inside @entry.around
  .
  (comma)? @entry.around)
  (#not-kind-eq? @entry.inside "comma"))

(comment) @comment.inside

(comment)+ @comment.around
