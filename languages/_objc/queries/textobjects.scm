(method_definition
  body: (_) @function.inside) @function.around

(block_literal
  body: (_) @function.inside) @function.around

[
  (class_implementation)
  (class_interface)
  (protocol_declaration)
] @class.around

(class_implementation
  name: (_)
  [
    (declaration)
    (function_definition)
    (method_definition)
    (property_implementation)
  ]+ @class.inside)

(class_interface
  name: (_)
  [
    (method_declaration)
    (property_declaration)
  ]+ @class.inside)

(protocol_declaration
  name: (_)
  [
    (method_declaration)
    (property_declaration)
  ]+ @class.inside)

(method_parameter
  name: (identifier) @parameter.inside) @parameter.around

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(dictionary_literal
  ((dictionary_pair
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)
