; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (case_clause)
  (class_definition)
  (for_expression)
  (function_definition)
  (lambda_expression)
  (template_body)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(class_parameter
  name: (identifier) @local.definition.variable.parameter)

(binding
  name: (identifier) @local.definition.variable.parameter)

(lambda_expression
  parameters: (identifier) @local.definition.variable.parameter)

(type_parameters
  name: (identifier) @local.definition.type.parameter)

(val_definition
  pattern: (identifier) @local.definition.variable)

(var_definition
  pattern: (identifier) @local.definition.variable)

(enumerator
  .
  (identifier) @local.definition.variable)

(case_clause
  pattern: (identifier) @local.definition.variable)

(capture_pattern
  name: (identifier) @local.definition.variable)

(typed_pattern
  pattern: (identifier) @local.definition.variable)

(template_body
  (val_definition
    pattern: (identifier) @local.definition.variable.other.member))

(template_body
  (var_definition
    pattern: (identifier) @local.definition.variable.other.member))

[
  (identifier)
  (type_identifier)
] @local.reference

(field_expression
  field: (identifier) @_)

(call_expression
  function: (identifier) @_)

(stable_identifier
  (identifier) @_)

(import_declaration
  (identifier) @_)
