(table_definition
  body: (_) @class.inside) @class.around

(enum_definition) @class.around

[
  (column_definition)
  (enum_value)
] @entry.around

(column_definition
  type: (_) @entry.inside)

(setting
  value: (_) @entry.inside) @entry.around

(records_body
  (record_row
    (_) @entry.inside @entry.around))

(comment) @comment.inside

(comment)+ @comment.around
