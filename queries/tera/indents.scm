[
  (block_statement)
  (filter_statement)
  (for_statement)
  (if_statement)
  (macro_statement)
] @indent.always

; The braces open the line
(_
  [
    "{%"
    "{%-"
  ] @outdent
  .
  [
    "endblock"
    "endfilter"
    "endfor"
    "endif"
    "endmacro"
  ])

(_
  .
  [
    "{%"
    "{%-"
  ] @outdent
  .
  [
    "elif"
    "else"
  ])

[
  (argument_list)
  (array)
  (parameter_list)
] @indent

[
  ")"
  "]"
] @outdent

[
  (comment_tag)
  (raw_statement)
] @opaque
