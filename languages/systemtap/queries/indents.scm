[
  (call_expression)
  (concatenated_string)
  (embedded_code)
  (expression_statement)
  (foreach_statement
    "(")
  (function_definition)
  (grouping_expression)
  (preprocessor_macro_definition)
  (probe_point_alias_epilogue)
  (probe_point_alias_prologue)
  (probe_point_definition)
  (probe_point_expansion)
  (return_statement)
  (tuple_capture)
  (tuple_index)
  (variable_declaration)
] @indent

[
  "%)"
  "%}"
  ")"
  "]"
  "}"
] @outdent

; The one of a definition is at its level, also below its probe points
((statement_block
  "{" @opener) @_block
  (#has-parent? @_block
    "function_definition" "probe_point_alias_epilogue" "probe_point_alias_prologue" "probe_point_definition"))

([
  (function_definition
    (statement_block
      "{" @outdent))
  (probe_point_alias_epilogue
    (statement_block
      "{" @outdent))
  (probe_point_alias_prologue
    (statement_block
      "{" @outdent))
  (probe_point_definition
    (statement_block
      "{" @outdent))
])

; Bodies without braces
((if_statement
  consequence: (_) @_body
  !alternative) @indent
  (#not-kind-eq? @_body "statement_block"))

((if_statement
  consequence: (_) @indent
  alternative: (_)) @anchor
  (#not-kind-eq? @indent "statement_block"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#not-kind-eq? @indent "statement_block")
  (#not-kind-eq? @indent "if_statement"))

((for_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "statement_block"))

((foreach_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "statement_block"))

((while_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "statement_block"))

; What is left open
(ERROR
  [
    "for"
    "foreach"
    "if"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  (probe_point)
  .
  "," @indent @extend)

(ERROR
  [
    "&&"
    "*"
    "+"
    "-"
    "/"
    ":"
    "="
    "?"
    "else"
    "||"
  ] @indent @extend)

(ERROR
  .
  "," @indent @extend)

[
  (comment)
  (string)
] @opaque
