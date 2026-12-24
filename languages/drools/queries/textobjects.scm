; inherits: java

(rule_declaration
  [
    (attribute)
    (conditions)
    (consequence)
  ]+ @function.inside
  "end") @function.around

(query_declaration
  [
    (_)
    ";"
  ]+ @function.inside
  "end") @function.around

(function_declaration
  body: (_)? @function.inside) @function.around

(type_declaration
  (type_field)+ @class.inside
  "end") @class.around

(constraints
  ((_) @parameter.inside
    .
    [
      ","
      ";"
    ]? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(operator_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map
  ((map_entry
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)
