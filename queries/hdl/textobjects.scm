(chip_definition
  body: (chip_body) @class.inside) @class.around

[
  (in_section
    (_) @parameter.inside @parameter.around)
  (out_section
    (_) @parameter.inside @parameter.around)
]

(part
  ((connection) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
