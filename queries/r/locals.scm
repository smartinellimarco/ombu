; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(function_definition) @local.scope

(parameters
  (parameter
    name: (identifier) @local.definition.variable.parameter))

(identifier) @local.reference

(call
  function: (identifier) @_)

(argument
  name: (identifier) @_)

(extract_operator
  rhs: (identifier) @_)

(namespace_operator
  (identifier) @_)
