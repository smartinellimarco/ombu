; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (annotation_targets)
  (const)
  (const_list)
  (enum)
  (field)
  (generics)
  (group)
  (implicit_generics)
  (interface)
  (method)
  (method_parameters)
  (named_return_types)
  (struct)
  (struct_shorthand)
  (union)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(block_text) @opaque

; What starts in the line of its bracket goes on under its start
((struct_shorthand
  .
  "(" @_open
  .
  (property) @anchor) @align
  (#same-line? @_open @anchor))

((const_list
  .
  "[" @_open
  .
  (const_value) @anchor) @align
  (#same-line? @_open @anchor))

(concatenated_string
  .
  (string) @anchor) @align

; What is left open
(ERROR
  "=" @indent @extend)

(ERROR
  [
    "("
    "["
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend
