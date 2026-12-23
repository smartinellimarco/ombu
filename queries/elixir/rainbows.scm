; From Helix (MPL-2.0).

[
  (block)
  (interpolation)
  (list)
  (tuple)
  (bitstring)
  (map)
  ; short-hand function captures like &(&1 + &2)
  (unary_operator
    operator: "&")
  (arguments "(" ")")
  (access_call)
  (sigil ["(" "[" "{" "|"])
] @rainbow.scope

[
  "(" ")"
  "{" "}"
  "[" "]"
  "<<" ">>"
  "#{"
] @rainbow.bracket

(sigil "|" @rainbow.bracket)
(map "%" @rainbow.bracket)
