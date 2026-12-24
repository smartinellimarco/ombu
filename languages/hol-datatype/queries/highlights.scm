; inherits: hol

; `tree = Leaf | Node 'a (tree list)`: all is a type but what goes after a `=` or a `|`
(name) @type

((name) @type.builtin
  (#any-of? @type.builtin "bool" "char" "ind" "int" "itself" "list" "num" "option" "real" "string" "unit" "word"))

((name) @type.parameter
  (#match? @type.parameter "^[α-ω]$"))

([
  (operator)
  "|"
] @_sign
  .
  [
    (application
      function: (name) @type.enum.variant)
    (name) @type.enum.variant
  ]
  (#any-of? @_sign "=" "|"))

((name) @variable.other.member
  .
  (annotation))
