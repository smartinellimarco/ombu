(procedure
  name: (identifier) @name) @definition.function

(procedure
  name: (qualified_name
    name: (identifier) @name)) @definition.method

(type_definition
  name: (identifier) @name) @definition.struct

(define_function
  (call_expression
    function: (identifier) @name)) @definition.function
