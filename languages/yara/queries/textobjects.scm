; From Helix (MPL-2.0).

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

(set
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
