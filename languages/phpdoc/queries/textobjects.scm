(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(shape_type
  ((shape_element) @entry.around
    .
    ","? @entry.around))

(shape_element
  key: (_)
  (_) @entry.inside .)

(arguments
  ((argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
