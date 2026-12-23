; From Helix (MPL-2.0).

[
  (array)
  (object)
] @indent

; What goes before a declaration is in it, and its level starts at its brace
[
  (adl
    "{" @anchor)
  (struct
    "{" @anchor)
  (union
    "{" @anchor)
] @indent

[
  "]"
  "}"
] @outdent
