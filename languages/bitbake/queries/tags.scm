; From Helix (MPL-2.0).

(python_function_definition
  name: (python_identifier) @name) @definition.function

[
  (anonymous_python_function
    (identifier) @name)
  (function_definition
    (identifier) @name)
] @definition.function

(variable_assignment
  .
  (identifier) @name) @definition.variable
