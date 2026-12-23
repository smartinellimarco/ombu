[
  (asset_script_declaration)
  (block)
  (contract_declaration)
  (event_declaration)
  (for_statement)
  (function_declaration)
  (script_declaration)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(variable
  name: (identifier) @local.definition.variable)

(field_pattern
  name: (identifier) @local.definition.variable
  .)

(field_pattern
  alias: (identifier) @local.definition.variable)

(identifier) @local.reference

(annotation
  name: (identifier) @_)

(annotation_argument
  name: (identifier) @_)

(builtin_identifier
  (identifier) @_)

(call_expression
  function: (identifier) @_)

(field_initializer
  name: (identifier) @_)

(field_declaration
  name: (identifier) @_)

(function_declaration
  name: (identifier) @_)
