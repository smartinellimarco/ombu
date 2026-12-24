; What it holds comes after its first `}}`
(block
  (block_start
    [
      "}}"
      "~}}"
    ] @anchor)) @indent.always

[
  (block_end)
  (else_tag)
] @outdent

[
  (block_start)
  (mustache)
  (partial)
  (sub_expression)
] @indent

[
  ")"
  "}}"
  "}}}"
  "}~}}"
  "~}}"
] @outdent

[
  (comment)
  (raw_content)
] @opaque
