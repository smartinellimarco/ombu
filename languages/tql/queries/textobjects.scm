[
  (else_block
    (pipeline) @class.inside)
  (pipeline_block
    (pipeline) @class.inside)
  (then_block
    (pipeline) @class.inside)
] @class.around

[
  (let_statement
    value: (_) @entry.inside)
  (record_field
    value: (_) @entry.inside)
] @entry.around

(call_expression
  ((call_argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
