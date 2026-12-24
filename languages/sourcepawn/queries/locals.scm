; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (for_statement)
  (function_declaration)
  (function_definition)
  (function_expression)
  (function_type)
  (functag)
  (funcenum_member)
  (local_function)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(block
  (variable_declaration
    (variable
      name: (identifier) @local.definition.variable)))

(for_statement
  start: (variable_declaration
    (variable
      name: (identifier) @local.definition.variable)))

(identifier) @local.reference

[
  (call_expression
    function: (identifier) @_)
  (field_expression
    field: (_) @_)
  (named_argument
    name: (_) @_)
  (new_expression
    type: (_) @_)
  (scoped_name
    (_) @_)
  (tag
    (identifier) @_)
  (type
    (identifier) @_)
]
