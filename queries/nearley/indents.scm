(rule) @indent @extend

(ERROR
  "->" @indent @extend)

; The grammar doesn't read a `|` that starts a line
(source_file
  (rule) @anchor
  .
  (ERROR) @indent @extend)

(group) @indent

")" @outdent

(cont) @opaque
