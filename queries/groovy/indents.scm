; From nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (case)
  (closure)
  (for_parameters)
  (list)
  (map)
  (parameter_list)
  (switch_block)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; The cases of a switch are one level in, and what they do another
(case) @extend

((for_in_loop
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "closure"))

((for_loop
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "closure"))

((while_loop
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "closure"))

((if_statement
  body: (_) @_body
  !else_body) @indent
  (#not-kind-eq? @_body "closure"))

[
  (groovy_doc)
  (string)
  (comment)
] @opaque
