[
  (arg "(")
  (arguments "(")
  (bin_op "(")
  (field ["(" "["])
  (index "[")
  (interface_body ["(" "{"])
  (metamethod "(")
  (parenthesized_expression)
  (record_array_type "(")
  (record_body ["(" "{"])
  (return_statement "(")
  (return_type "(")
  (table_constructor)
  (table_entry ["(" "["])
  (table_type)
  (type_annotation "(")
  (type_declaration "(")
  (type_tuple)
  (type_union "(")
  (typearg "(")
  (typeargs)
  (typedef "(")
  (var "<")
  (varargs "(")
  (variadic_type "(")
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

[
  (typeargs
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (var
    [
      "<"
      ">"
    ] @rainbow.bracket)
] @rainbow.scope
