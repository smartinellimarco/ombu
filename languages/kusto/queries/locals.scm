(function) @local.scope

(let_statement
  name: (identifier) @local.definition.variable)

(let_statement
  name: (identifier) @local.definition.function
  value: (function))

(parameter
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(member_expression
  member: (identifier) @_)

(named_expression
  name: (identifier) @_)

(column
  name: (identifier) @_)

(setting
  value: (identifier) @_)

(operator
  chart: (identifier) @_)
