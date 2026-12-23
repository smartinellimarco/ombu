; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (arguments)
  (bitstring)
  (do_block)
  (list)
  (map)
  (stab_clause)
  (tuple)
] @indent

[
  ")"
  ">>"
  "]"
  "after"
  "catch"
  "else"
  "end"
  "rescue"
  "}"
] @outdent

((binary_operator
  operator: [
    "::"
    "<-"
    "="
  ] @_operator
  right: (_) @_right) @indent
  (#not-same-line? @_operator @_right))

(ERROR
  "do" @indent @extend)

(ERROR
  "->" @indent @extend)
