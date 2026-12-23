(word_definition
  (start_definition)
  .
  (word) @name) @definition.function

((builtin
  (core) @_core)
  .
  (word) @name @definition.variable
  (#match? @_core "(?i)^(2constant|2variable|constant|create|fconstant|fvariable|value|variable)$"))
