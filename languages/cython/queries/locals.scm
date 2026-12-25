; inherits: python
(c_function_definition) @local.scope

(c_parameter
  .
  (identifier) @local.definition.variable.parameter)

([
  (array_declarator
    declarator: (identifier) @local.definition.variable.parameter)
  (c_parameter
    declarator: (identifier) @local.definition.variable.parameter)
  (c_typed_parameter
    declarator: (identifier) @local.definition.variable.parameter)
  (pointer_declarator
    declarator: (identifier) @local.definition.variable.parameter)
]
  (#has-ancestor? @local.definition.variable.parameter "c_parameters" "parameters"))

((c_parameter
  .
  (identifier) @local.definition.variable.builtin)
  (#any-of? @local.definition.variable.builtin "cls" "self"))

; The name of a type isn't a variable
(c_type
  (identifier) @_)
