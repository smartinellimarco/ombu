; From Helix (MPL-2.0).

; TOML keeps table/array-of-table bodies flat (keys at column 0), so only
; multi-line value arrays and inline tables indent; their closers dedent.
[
  (array)
  (inline_table)
] @indent

[
  "]"
  "}"
] @outdent

(string) @opaque
