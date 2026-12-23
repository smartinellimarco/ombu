((rule
  (targets
    (word) @name)) @definition.function
  (#not-match? @name "^\\."))

(define_directive
  name: (word) @name) @definition.function

(makefile
  (variable_assignment
    name: (word) @name) @definition.variable)
