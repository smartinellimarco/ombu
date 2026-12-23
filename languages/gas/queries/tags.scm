(label
  name: (symbol) @name) @definition.function

(preproc_def
  name: (symbol) @name) @definition.macro

((directive
  name: (directive_name) @_name
  .
  (operand
    .
    (symbol) @name)) @definition.macro
  (#eq? @_name ".macro"))

((directive
  name: (directive_name) @_name
  .
  (operand
    .
    (symbol) @name)) @definition.constant
  (#any-of? @_name ".equ" ".equiv" ".set"))

(assignment
  name: (symbol) @name) @definition.constant
