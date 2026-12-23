; From nvim-treesitter (Apache-2.0).

[
  (block)
  (for_statement)
  (function_declaration)
  (function_literal)
  (static_method_declaration)
] @local.scope

(parameter_declaration
  name: (identifier) @local.definition.variable.parameter)

(receiver
  name: (identifier) @local.definition.variable.parameter)

(var_declaration
  var_list: (expression_list
    (reference_expression
      (identifier) @local.definition.variable)))

(var_declaration
  var_list: (expression_list
    (mutable_expression
      (reference_expression
        (identifier) @local.definition.variable))))

(var_definition
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

(selector_expression
  field: (reference_expression
    (identifier) @_))

(field_name
  (reference_expression
    (identifier) @_))

(call_expression
  name: (reference_expression
    (identifier) @_))

(type_reference_expression
  (identifier) @_)
