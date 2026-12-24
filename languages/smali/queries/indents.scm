; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (annotation_directive)
  (array_data_directive)
  (field_definition)
  (method_definition)
  (packed_switch_directive)
  (param_directive)
  (parameter_directive)
  (sparse_switch_directive)
  (subannotation_directive)
  (list)
] @indent

[
  ".end annotation"
  ".end array-data"
  ".end field"
  ".end method"
  ".end packed-switch"
  ".end param"
  ".end parameter"
  ".end sparse-switch"
  ".end subannotation"
  "}"
] @outdent

; What is left open
(ERROR
  [
    ".array-data"
    ".packed-switch"
    ".sparse-switch"
  ] @opener) @indent @extend
