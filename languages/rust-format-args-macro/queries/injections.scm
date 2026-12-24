; inherits: rust
; From Helix (MPL-2.0).

; The strings of `println!` and of the macros like it
([
  (raw_string_literal
    (string_content) @injection.content)
  (string_literal
    (string_content) @injection.content)
] @_string
  (#set! injection.language "rust-format-args")
  (#set! injection.include-children)
  (#set! injection.combined "parent"))
