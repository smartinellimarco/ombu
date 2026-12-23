; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (closure)
  (for_in_loop)
  (for_loop)
  (function_definition)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(declaration
  name: (identifier) @local.definition.variable)

(for_in_loop
  variable: (identifier) @local.definition.variable)

(generic_param
  name: (identifier) @local.definition.type.parameter)

(identifier) @local.reference

[
  (dotted_identifier
    (_)
    (identifier) @_)
  (map_item
    key: (identifier) @_)
  (function_call
    function: (identifier) @_)
  (juxt_function_call
    function: (identifier) @_)
]
