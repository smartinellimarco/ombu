(source_file) @local.scope

((builtin
  (core) @_core)
  .
  (word) @local.definition.variable
  (#match? @_core "(?i)^(2constant|2variable|constant|create|fconstant|fvariable|value|variable)$"))

(word) @local.reference
