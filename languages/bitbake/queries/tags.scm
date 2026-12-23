[
  (function_definition
    name: (name) @name)
  (python_function
    name: (name) @name)
  (python_definition
    name: (identifier) @name)
] @definition.function

(variable_assignment
  name: (name) @name) @definition.variable
