; inherits: markdown
; From Helix (MPL-2.0).

; What says no language is Rust, and so is what says how to test it
(fenced_code_block
  .
  (fenced_code_block_delimiter)
  .
  (block_continuation)?
  .
  (code_fence_content) @injection.content
  (#set! injection.language "rust")
  (#set! injection.include-unnamed-children))

((fenced_code_block
  (info_string
    (language) @_said)
  (code_fence_content) @injection.content)
  (#match? @_said
    "^(rust\\b|ignore|should_panic|no_run|compile_fail|standalone_crate|test_harness|custom\\b|edition[0-9]+)")
  (#set! injection.language "rust")
  (#set! injection.include-unnamed-children))
