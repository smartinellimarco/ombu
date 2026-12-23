; From nvim-treesitter (Apache-2.0).

(closure) @local.scope

(closure_variables
  (ident) @local.definition.variable.parameter)

(ident) @local.reference

(function_call
  function_name: (ident) @_)

(field
  (ident) @_)

(named_argument
  name: (ident) @_)
