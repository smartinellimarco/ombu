[
  (autoescape_block)
  (block_block)
  (call_block)
  (filter_block)
  (for_block)
  (if_block)
  (macro_block)
  (set_block)
  (trans_block)
  (with_block)
] @indent.always

; The braces open the line
(_
  [
    "{%"
    "{%-"
    "{%+"
  ] @outdent
  .
  [
    (endautoescape_statement)
    (endblock_statement)
    (endcall_statement)
    (endfilter_statement)
    (endfor_statement)
    (endif_statement)
    (endmacro_statement)
    (endset_statement)
    (endtrans_statement)
    (endwith_statement)
  ])

(_
  .
  [
    "{%"
    "{%-"
    "{%+"
  ] @outdent
  .
  [
    (elif_statement)
    (else_statement)
    (pluralize_statement)
  ])

[
  (dict_literal)
  (function_call)
  (list_literal)
  (render_expression)
  (statement)
  (tuple_literal)
] @indent

(statement
  [
    "%}"
    "-%}"
  ] @outdent)

(render_expression
  [
    "-}}"
    "}}"
  ] @outdent)

[
  "]"
  "}"
] @outdent

[
  (comment)
  (raw_block)
] @opaque

(function_call
  ")" @outdent)

(tuple_literal
  ")" @outdent)
