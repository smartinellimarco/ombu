; From Helix (MPL-2.0).

; A value goes on below where it starts
(option
  value: (_) @anchor) @align

; What is left open
((option
  value: (_) @anchor)
  .
  (line_continuation) @align @extend)
