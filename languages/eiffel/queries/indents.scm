; From Helix (MPL-2.0).

[
  (actuals)
  (check)
  (conditional)
  (converters)
  (creation_clause)
  (exit_condition)
  (feature_adaptation)
  (feature_clause)
  (feature_declaration)
  (formal_arguments)
  (inheritance)
  (initialization)
  (internal)
  (invariant)
  (local_declarations)
  (loop_body)
  (multi_branch)
  (notes)
  (postcondition)
  (precondition)
  (redefine)
  (rename)
  (rescue)
  (undefine)
  (variant)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (verbatim_string)
] @opaque

; What closes one of these is at its level
[
  (check
    "end" @outdent)
  (conditional
    [
      "elseif"
      "end"
    ] @outdent)
  (else_part
    "else" @outdent)
  (multi_branch
    "end" @outdent)
  (when_part
    "when" @outdent)
]

; Nothing closes these: what is below them and deeper goes on
[
  (internal)
  (local_declarations)
  (loop_body)
  (postcondition)
  (precondition)
  (rescue)
] @extend

; What is left open
(ERROR
  [
    "class"
    "feature"
    "from"
    "if"
    "inspect"
    (new_feature)
    (routine_mark)
  ] @opener) @indent @extend

(ERROR
  [
    "else"
    "loop"
    "until"
  ] @indent @extend)

(feature_clause
  "feature"
  .
  "\n" @extend
  .)
