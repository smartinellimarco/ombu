; From Helix (MPL-2.0).

[
  (primary_constructor)
  (string_literal)
  (catch_block)
  (class_body)
  (collection_literal)
  (delegation_specifier "(")
  (do_while_statement)
  (enum_class_body)
  (file_annotation "[")
  (for_statement)
  (function_type_parameters)
  (function_value_parameters)
  (getter "(")
  (if_expression)
  (indexing_suffix)
  (lambda_literal)
  (multi_variable_declaration)
  (parenthesized_expression)
  (parenthesized_type)
  (parenthesized_user_type)
  (setter "(")
  (value_arguments)
  (when_expression)
  (when_subject)
  (while_statement)
  (annotation "[")
  (anonymous_initializer)
  (context_receiver)
  (control_structure_body "{")
  (finally_block)
  (function_body "{")
  (secondary_constructor "{")
  (try_expression)
  (type_arguments)
  (type_parameters)
] @rainbow.scope

(super_expression ["<" ">"] @rainbow.bracket) @rainbow.scope
(type_arguments ["<" ">"] @rainbow.bracket)
(type_parameters ["<" ">"] @rainbow.bracket)

[
  "(" ")"
  "{" "}"
  "[" "]"
] @rainbow.bracket
