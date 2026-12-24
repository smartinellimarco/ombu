; From nvim-treesitter (Apache-2.0).

[
  (block)
  (for_statement)
  (function_declaration)
  (function_literal)
  (if_expression)
  (select_arm)
  (short_lambda)
] @local.scope

(const_definition
  name: (identifier) @local.definition.constant)

(parameter_declaration
  name: (identifier) @local.definition.variable.parameter)

(receiver
  name: (identifier) @local.definition.variable.parameter)

(short_lambda
  (identifier) @local.definition.variable.parameter)

(short_lambda
  body: (identifier) @_)

(type_parameter
  name: (type_identifier) @local.definition.type.parameter)

(var_declaration
  left: [
    (identifier) @local.definition.variable
    (mutable_expression
      (identifier) @local.definition.variable)
    (expression_list
      (identifier) @local.definition.variable)
    (expression_list
      (mutable_expression
        (identifier) @local.definition.variable))
  ])

(range_clause
  left: (identifier) @local.definition.variable)

[
  (identifier)
  (type_identifier)
] @local.reference

; The ones that aren't of a variable
(call_expression
  function: (identifier) @_)

(attribute
  (_
    (identifier) @_))

(import_path
  (identifier) @_)

(label_name
  (identifier) @_)

(qualified_type
  name: (type_identifier) @_)
