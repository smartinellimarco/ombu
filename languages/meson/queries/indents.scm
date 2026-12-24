; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (array)
  (dictionary)
  (foreach)
  (if)
  (index)
  (member)
  (parenthesized)
  (ternary)
  (testcase)
] @indent

[
  ")"
  "]"
  "elif"
  "else"
  "endforeach"
  "endif"
  "endtestcase"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "!="
    "*"
    "+"
    "+="
    "-"
    "/"
    ":"
    "<"
    "<="
    "="
    "=="
    ">"
    ">="
    "?"
    "and"
    "in"
    "or"
  ] @indent @extend)

(ERROR
  [
    "foreach"
    "if"
    "testcase"
  ] @opener) @indent @extend

(ERROR
  [
    "("
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

(string) @opaque
