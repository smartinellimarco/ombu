; inherits: cpp

(cbuffer_specifier
  "(") @indent

"CBUFFER_END" @outdent

; What is left open
(ERROR
  "<" @indent @extend .)

(ERROR
  "CBUFFER_START" @opener
  ")" @indent @extend)
