(assign_statement
  name: (identifier) @local.definition.variable)

(capture_statement
  name: (identifier) @local.definition.variable)

(for_statement
  item: (identifier) @local.definition.variable)

(tablerow_statement
  item: (identifier) @local.definition.variable)

(doc_param
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(access
  property: (identifier) @_)

(argument
  name: (identifier) @_)

(argument
  name: (access
    (identifier) @_))

(parameter
  name: (identifier) @_)
