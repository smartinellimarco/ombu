[
  (actual_parameter "(")
  (actual_parameters)
  (array_creation)
  (assignment "(")
  (attribute_list)
  (block)
  (cast)
  (class_body)
  (decl_field "(")
  (decl_field "[")
  (decl_method)
  (decl_variable "(")
  (decl_variable "[")
  (delete "(")
  (enum_body)
  (enum_member "(")
  (expression_binary "(")
  (expression_prefix "(")
  (expression_suffix "(")
  (for)
  (foreach)
  (formal_parameter "(")
  (formal_parameter "[")
  (if)
  (invokation "(")
  (key_access)
  (member_access "(")
  (return "(")
  (statement_expression "(")
  (switch)
  (switch_body)
  (switch_case "(")
  (type_array)
  (type_parameters)
  (types)
  (while)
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
  (type_parameters
    [
      "<"
      ">"
    ] @rainbow.bracket)
  (types
    [
      "<"
      ">"
    ] @rainbow.bracket)
]
