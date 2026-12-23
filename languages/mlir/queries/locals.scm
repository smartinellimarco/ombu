[
  (operation)
  (region)
] @local.scope

; What a function takes is of the function, and what an operation gives is of the region it is in.
(operation
  name: (operation_name) @_name
  (group
    (value) @local.definition.variable.parameter)
  (#match? @_name "func$"))

(block
  arguments: (group
    (value) @local.definition.variable.parameter))

(value) @local.reference
