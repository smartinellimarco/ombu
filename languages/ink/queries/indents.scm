; From Helix (MPL-2.0).

; The text of a choice goes below its text
(choice_block
  (choice
    (choice_marks)
    .
    _ @anchor)) @align @extend

(gather_block
  (gather)
  .
  (_) @anchor) @align @extend

[
  (alt_arm)
  (cond_arm)
] @indent

(block_comment) @opaque

; { a:
; - else:
(cond_block
  "{" @opener)
