; inherits: c

(method_definition
  (compound_statement) @function.inside) @function.around

(block_literal
  (compound_statement) @function.inside) @function.around

[
  (class_implementation)
  (class_interface)
  (protocol_declaration)
] @class.around

(class_implementation
  (implementation_definition)+ @class.inside)

(class_interface
  (method_declaration)+ @class.inside)

(method_parameter
  (identifier) @parameter.inside) @parameter.around

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(dictionary_literal
  ((dictionary_pair
    ":"
    .
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)
