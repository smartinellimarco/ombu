; inherits: _semicolon
[
  (directive)
  (if_directive)
  (map_entry)
  (rewrite_directive)
] @indent

"}" @outdent

(string) @opaque

; log_format a '$b'
;              '$c';
((directive
  name: (name) @_name
  .
  (_)
  .
  (string) @anchor) @align
  (#eq? @_name "log_format"))

; What is left open
(ERROR
  (name) @indent @extend .)
