[
  (abstract_enum_class_declaration)
  (arguments)
  (array)
  (attribute_modifier)
  (braced_expression)
  (capability_list)
  (cast_expression)
  (catch_clause)
  (collection)
  (compound_statement)
  (embedded_braced_expression)
  (enum_class_declaration)
  (enum_declaration)
  (for_statement)
  (foreach_statement)
  (function_type_specifier)
  (list_expression)
  (member_declarations)
  (module_attribute)
  (parameters "(")
  (parenthesized_expression)
  (shape)
  (shape_type_specifier)
  (splice)
  (subscript_expression)
  (switch_statement)
  (trait_use_clause "{")
  (tuple)
  (tuple_type_specifier)
  (type_arguments)
  (type_parameters)
  (unset_statement)
  (use_clause "(")
  (use_statement "{")
  (using_statement "(")
  (xhp_enum_type)
  (xhp_spread_expression)
] @rainbow.scope

[
  "("
  ")"
  "["
  "]"
  "${"
  "{"
  "}"
] @rainbow.bracket

(attribute_modifier
  [
    "<<"
    ">>"
  ] @rainbow.bracket)

(module_attribute
  [
    "<<"
    ">>"
  ] @rainbow.bracket)

(type_arguments
  [
    "<"
    ">"
  ] @rainbow.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @rainbow.bracket)
