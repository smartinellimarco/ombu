[
  (array_literal)
  (attribute_declaration)
  (available_expression)
  (catch_clause
    "(")
  (class_implementation
    "(")
  (class_interface
    "(")
  (dictionary_literal)
  (encode_expression)
  (enum_specifier
    "(")
  (instance_variables)
  (message_expression)
  (method_type)
  (property_attributes_declaration)
  (property_implementation
    "(")
  (protocol_expression)
  (protocol_reference_list)
  (selector_expression)
  (type_parameters)
] @rainbow.scope

(attribute_declaration
  "[[" @rainbow.bracket)

(protocol_reference_list
  [
    "<"
    ">"
  ] @rainbow.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @rainbow.bracket)
