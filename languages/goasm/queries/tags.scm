(function
  name: (operand
    .
    (symbol) @name)) @definition.function

(data
  "GLOBL"
  name: (operand
    .
    (symbol) @name)) @definition.constant

(preproc_def
  name: (symbol) @name) @definition.macro
