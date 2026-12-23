(clause_term
  [
    (atom) @name
    (functional_notation
      function: (atom) @name)
  ]) @definition.function

((clause_term
  (operator_notation
    .
    [
      (atom) @name
      (functional_notation
        function: (atom) @name)
    ]
    .
    (binary_operator) @_neck)) @definition.function
  (#any-of? @_neck "-->" ":-" "=>"))
