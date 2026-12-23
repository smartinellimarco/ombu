; From Helix (MPL-2.0).

[
  (function_body)
  (instruction_switch)
] @indent

"}" @outdent

; The labels stay at the start of their line
(function_body
  (label) @outdent)

(instruction_switch
  "]" @outdent)
