; From Helix (MPL-2.0).

[
  (ability_declaration)
  (delay_block)
  (exp_let)
  (literal_list)
  (match_expression)
  (match_expression_lambda)
  (pattern_case)
  (record)
  (term_definition)
  (tuple_or_parenthesized)
  (type_declaration)
  (type_signature)
] @indent

(handler
  "handle" @anchor
  .
  (block) @indent)

(handler
  "with" @anchor
  .
  (block) @indent)

(exp_if
  "then" @anchor
  consequence: (block) @indent)

(exp_if
  "else" @anchor
  alternative: (block) @indent)

(else_if
  "then" @anchor
  consequence: (block) @indent)

[
  "]"
  "}"
  ")"
] @outdent

[
  (doc_block)
  (literal_text)
] @opaque
