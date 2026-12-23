(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(table_type
  ((table_field) @entry.around
    .
    [
      ","
      ";"
    ]? @entry.around))

(table_field
  type: (_) @entry.inside)
