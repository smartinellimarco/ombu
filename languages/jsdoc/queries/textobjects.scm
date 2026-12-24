(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(object_type
  ((member) @entry.around
    .
    ","? @entry.around))

(member
  ":"
  .
  (_) @entry.inside .)
