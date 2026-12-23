; From Helix (MPL-2.0).

[
  (argument_list_expression)
  (attribute "(")
  (bitcast_expression)
  (case_compound_statement)
  (compound_statement)
  (const_expression "(")
  (continuing_compound_statement)
  (for_statement)
  (function_declaration)
  (lhs_expression "(")
  (loop_statement)
  (parameter_list)
  (parenthesized_expression)
  (postfix_expression "[")
  (struct_declaration)
  (subscript_expression)
  (switch_body)
  (switch_statement)
  (type_declaration "<")
  (variable_qualifier)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @rainbow.bracket

(variable_qualifier ["<" ">"] @rainbow.bracket)
(type_declaration ["<" ">"] @rainbow.bracket)
(bitcast_expression ["<" ">"] @rainbow.bracket)
