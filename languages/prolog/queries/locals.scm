(clause) @local.scope

[
  (clause
    (compound
      arguments: (arguments
        (variable) @local.definition.variable.parameter)))
  (rule
    head: [
      (compound
        arguments: (arguments
          (variable) @local.definition.variable.parameter))
      (conjunction
        .
        (compound
          arguments: (arguments
            (variable) @local.definition.variable.parameter)))
    ])
]

(variable) @local.reference

((variable) @_
  (#eq? @_ "_"))
