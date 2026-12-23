; From nvim-treesitter (Apache-2.0).

(function_definition) @local.scope

((function_definition
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(parameter
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(member_expression
  member: (identifier) @_)
