; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (array_literal)
  (block)
  (call_arguments)
  (enum_entries)
  (enum_struct)
  (funcenum)
  (methodmap)
  (methodmap_property)
  (parameter_declarations)
  (parenthesized_expression)
  (struct)
  (struct_constructor)
  (switch_case)
  (switch_statement)
  (typeset)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque

; Bodies without braces
((condition_statement
  truePath: (_) @_body
  !falsePath) @indent
  (#not-kind-eq? @_body "block"))

((for_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((while_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))
