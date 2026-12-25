; What a tag holds comes after its first `}}`
[
  (default_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (export_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (for_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (fragment_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (function_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (if_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (layout_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (set_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
  (slot_block
    .
    (_
      [
        "-}}"
        "}}"
      ] @anchor))
] @indent.always

[
  (default_tag_end)
  (else_if_tag)
  (else_tag)
  (export_tag_end)
  (for_tag_end)
  (fragment_tag_end)
  (function_tag_end)
  (if_tag_end)
  (layout_tag_end)
  (set_tag_end)
  (slot_tag_end)
] @outdent

; What goes on below in an `{{ else if` is at the level of the block
(else_if_tag
  [
    "{{"
    "{{-"
  ] @opener)

; What is left open
(ERROR
  [
    (for_tag_start)
    (if_tag_start)
  ] @opener) @indent @extend

(comment_tag) @opaque
