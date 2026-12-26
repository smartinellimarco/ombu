; inherits: _semicolon
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (oneof)
  (service)
] @indent

; a.b c = 1
;     [d = e];
([
  (enum_field)
  (field)
  (map_field)
  (oneof_field)
  (option)
] @indent.twice
  (#not-match? @indent.twice "^[^\\n]*[<\\[({]\\s*\\n"))

; rpc A(B)
;     returns (C);
((rpc
  "rpc" @anchor
  "returns" @indent.twice)
  (#first-on-line? @indent.twice))

; What is left open
((ERROR
  "rpc" @opener) @indent.twice @extend
  (#match? @extend "\\brpc\\s+\\w+\\([^)]*\\)\\s*$"))

(ERROR
  "=" @indent.twice @extend .)

(ERROR
  "=" @_before
  .
  (_) @indent.twice @extend .)

(comment) @opaque
