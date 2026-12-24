[
  (procedure)
  (procedure_declaration)
] @local.scope

; `a(1)` is of the array that a `dim` says, or a call
(declarator
  name: (identifier) @local.definition.variable)

(declarator
  name: (call_expression
    function: (identifier) @local.definition.variable))

(parameter
  name: (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

; A name that is called is not the variable
(procedure
  name: (identifier) @_)

(field_declaration
  name: (identifier) @_)
