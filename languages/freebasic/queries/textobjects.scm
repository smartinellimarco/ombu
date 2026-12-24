; inherits: _basic

(enum_definition
  body: (enum_body) @class.inside) @class.around

(enum_entry) @entry.inside @entry.around

(macro_parameters
  ((identifier) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
