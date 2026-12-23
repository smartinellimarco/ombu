; From nvim-treesitter (Apache-2.0).

; The braces take the blanks before them, so the tag says the line
(paired_statement
  .
  "{%"
  .
  (tag_name) @anchor) @indent.always

; The braces open the line
(paired_statement
  "{%" @outdent
  .
  (tag_name)
  .
  (end_paired_statement))

(branch_statement
  .
  "{%" @outdent)

[
  (paired_comment)
  (unpaired_comment)
] @opaque
