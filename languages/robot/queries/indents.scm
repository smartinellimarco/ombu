; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (keyword_definition)
  (test_case_definition)
] @indent @extend

[
  (for_statement)
  (group_statement)
  (if_statement)
  (try_statement)
  (while_statement)
] @indent

(ERROR
  [
    "FOR"
    "GROUP"
    "IF"
    "TRY"
    "WHILE"
  ] @indent @extend)

[
  "ELSE"
  "ELSE IF"
  "END"
  "EXCEPT"
  "FINALLY"
] @outdent

; What is left open
(ERROR
  [
    "FOR"
    "GROUP"
    "IF"
    "TRY"
    "WHILE"
  ] @opener) @indent @extend
