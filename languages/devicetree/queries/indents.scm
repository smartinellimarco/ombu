; From nvim-treesitter (Apache-2.0).

(node
  "{" @anchor) @indent

[
  (argument_list)
  (byte_string_literal)
  (integer_cells)
] @indent

[
  ")"
  ">"
  "}"
] @outdent

; reg = <1>,
;     <2>;
((property
  "=" @_sign
  .
  value: (_) @anchor) @align
  (#same-line? @_sign @anchor))

; The directives stay at the start of their line
[
  "#define"
  "#elif"
  "#elifdef"
  "#elifndef"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#include"
  "#undef"
] @margin

; What is left open
(ERROR
  "<" @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

((ERROR
  "=" @_sign
  .
  (_) @anchor
  .
  ",") @align @extend
  (#same-line? @_sign @anchor))

(ERROR
  [
    "<"
    "="
  ] @indent @extend)

((comment) @opaque
  (#match? @opaque "^/[*]"))

(ERROR
  "=" @opener
  "," @indent @extend .)
