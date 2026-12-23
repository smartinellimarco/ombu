; From Helix (MPL-2.0).

(binary_operator
  lhs: [
    (identifier)
    (string)
  ] @name
  operator: [
    "<-"
    "<<-"
    "="
  ]
  rhs: (function_definition)) @definition.function

(program
  (binary_operator
    lhs: (identifier) @name
    operator: [
      "<-"
      "="
    ])) @definition.variable
