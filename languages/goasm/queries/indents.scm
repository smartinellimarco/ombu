; TEXT a(SB), $0
; 	RET
(function) @indent @extend

; #define A \
; 	RET
(preproc_def) @indent

((instruction
  name: (symbol) @_name) @extend.prevent-once
  (#eq? @_name "RET"))

(label) @outdent

[
  (preproc_def)
  (preproc_include)
  (preproc_line)
] @margin

(block_comment) @opaque
