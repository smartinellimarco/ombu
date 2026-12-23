; inherits: c
; From nvim-treesitter (Apache-2.0).

((foreach_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))

((foreach_instance_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))
