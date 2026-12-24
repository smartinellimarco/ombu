[
  (anonymous_procedure)
  (exception_handler)
  (procedure_declaration)
  (procedure_definition)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(procedure_definition
  (var_section
    (var_declaration
      name: (identifier) @local.definition.variable)))

(procedure_definition
  (const_section
    (const_declaration
      name: (identifier) @local.definition.constant)))

(var_statement
  name: (identifier) @local.definition.variable)

(for_statement
  "var"
  variable: (identifier) @local.definition.variable)

(exception_handler
  name: (identifier) @local.definition.variable)

(identifier) @local.reference

; Names of something else
[
  (accessor
    (identifier) @_)
  (call_expression
    function: (identifier) @_)
  (field_constant
    name: (identifier) @_)
  (inherited
    name: (identifier) @_)
  (member_expression
    member: (identifier) @_)
  (named_argument
    name: (identifier) @_)
]
