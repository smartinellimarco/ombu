; From nvim-treesitter (Apache-2.0).

[
  (catch_clause)
  (compound_statement)
  (constructor_literal)
  (for_statement)
  (function_decl)
  (function_literal)
  (with_statement)
] @local.scope

(variable_decl
  variable: (identifier) @local.definition.variable)

(parameter
  parameter: (identifier) @local.definition.variable.parameter)

(import
  module: (identifier) @local.definition.namespace
  .)

(import
  symbol: (identifier) @local.definition.variable)

(function_decl
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

(class_decl
  name: (identifier) @local.definition.type)

(identifier) @local.reference

(argument_list
  argument: (identifier) @_)

(data_member
  name: (identifier) @_)

(invocation
  .
  name: (identifier) @_)

(_
  "->"
  .
  (identifier) @_)
