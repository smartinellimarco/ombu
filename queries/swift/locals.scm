; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (catch_block)
  (computed_getter)
  (computed_setter)
  (do_statement)
  (for_statement)
  (function_declaration)
  (if_statement)
  (init_declaration)
  (lambda_literal)
  (repeat_while_statement)
  (subscript_declaration)
  (switch_entry)
  (while_statement)
] @local.scope

(function_declaration
  name: (simple_identifier) @local.definition.function
  (#set! local.scope "parent"))

(parameter
  name: (simple_identifier) @local.definition.variable.parameter)

(lambda_parameter
  name: (simple_identifier) @local.definition.variable.parameter)

(pattern
  bound_identifier: (simple_identifier) @local.definition.variable)

(class_body
  (property_declaration
    name: (pattern
      bound_identifier: (simple_identifier) @local.definition.variable.other.member)))

(enum_class_body
  (property_declaration
    name: (pattern
      bound_identifier: (simple_identifier) @local.definition.variable.other.member)))

(type_parameter
  .
  (type_identifier) @local.definition.type.parameter)

[
  (simple_identifier)
  (type_identifier)
] @local.reference

(call_expression
  .
  (simple_identifier) @_)

(navigation_suffix
  (simple_identifier) @_)

(parameter
  external_name: (simple_identifier) @_)

(value_argument_label
  (simple_identifier) @_)

(prefix_expression
  operation: "."
  target: (simple_identifier) @_)

(identifier
  (simple_identifier) @_)
