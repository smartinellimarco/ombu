; From Helix (MPL-2.0).

(class
  body: (record_body
    (body)? @class.inside)) @class.around

(multiclass
  (multiclass_body) @class.inside) @class.around

(def
  (record_body
    (body)? @class.inside)) @class.around

[
  (instruction
    (value) @entry.inside)
  (let_instruction
    (value) @entry.inside)
] @entry.around

(template_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(dag_arg_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(value_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around

(multiline_comment) @comment.inside @comment.around
