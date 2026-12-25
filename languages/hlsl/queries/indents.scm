; inherits: cpp

(cbuffer_specifier
  "(") @indent

(effect_annotations) @indent

"CBUFFER_END" @outdent

(effect_annotations
  ">" @outdent)

; What is left open
(ERROR
  "<" @indent @extend .)

(ERROR
  "CBUFFER_START" @opener
  ")" @indent @extend)
