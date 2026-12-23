; From nvim-treesitter (Apache-2.0).

((class_body) @local.scope
  (#set! local.scope-inherits false))

[
  (block)
  (decl_method)
  (for)
  (foreach)
] @local.scope

(decl_field
  name: (identifier) @local.definition.variable.other.member)

(formal_parameter
  name: (identifier) @local.definition.variable.parameter)

(decl_variable
  name: (identifier) @local.definition.variable)

(iterator
  (identifier) @local.definition.variable)

(type_parameter
  name: (identifier) @local.definition.type.parameter)

(identifier) @local.reference

(member_access
  member: (identifier) @_)

(invokation
  invoked: (identifier) @_)

(actual_parameter
  name: (identifier) @_)

(type_identifier
  (identifier) @_)
