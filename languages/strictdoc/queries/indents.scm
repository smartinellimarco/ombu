; - TYPE: Parent
;   VALUE: A-1
(item) @indent @extend

; OPTIONS:
;   MARKUP: HTML
(field
  (field)) @indent @extend

((field
  name: (field_name) @_name
  !value) @indent @extend
  (#any-of? @_name "METADATA" "OPTIONS" "PROPERTIES"))

(multiline_text) @opaque
