(rule_definition
  body: (rule_body
    "{"
    .
    (_)+ @class.inside
    "}")) @class.around

(meta_definition
  value: (_) @entry.inside) @entry.around

(string_definition
  value: (_) @entry.inside) @entry.around

(string_set
  ((string_identifier) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
