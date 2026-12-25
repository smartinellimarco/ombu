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

[
  (charlist)
  (string)
] @opaque

; What is left open
(ERROR
  [
    "do"
    "fn"
  ] @opener) @indent @extend

; `true ->` and `a =`, which nothing follows
(ERROR
  (operator_identifier) @indent @extend)

(stab_clause
  "->" @indent
  (body) @extend
  (#match? @extend "^\\s*$"))

(ERROR
  "->" @indent @extend)

(ERROR
  (identifier)
  .
  (call)
  .
  "," @indent @extend .)
