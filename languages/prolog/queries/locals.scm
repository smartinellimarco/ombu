(clause_term) @local.scope

(clause_term
  (functional_notation
    (arg_list
      (variable_term) @local.definition.variable.parameter)))

((clause_term
  (operator_notation
    .
    (functional_notation
      (arg_list
        (variable_term) @local.definition.variable.parameter))
    .
    (binary_operator) @_neck))
  (#any-of? @_neck "-->" ":-" "=>"))

(variable_term) @local.reference

((variable_term) @_
  (#eq? @_ "_"))
