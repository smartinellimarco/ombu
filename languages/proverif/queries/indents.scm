[
  (arguments)
  (block)
  (choice)
  (input)
  (macro_body)
  (names)
  (output)
  (parameters)
  (tuple)
  (types)
] @indent

[
  ")"
  "."
  "]"
  "}"
] @outdent

(function_declaration
  "reduc" @outdent)

; What is declared goes under its keyword
[
  (clauses_declaration)
  (const_declaration)
  (equation_declaration)
  (free_declaration)
  (function_declaration)
  (lemma_declaration)
  (letfun_declaration)
  (main)
  (noninterf_declaration)
  (nounif_declaration)
  (process_declaration)
  (query_declaration)
  (reduction_declaration)
] @indent

; let a =
;   b in
(let_process
  "=" @anchor
  value: (_) @indent
  (#not-same-line? @anchor @indent))

(let_expression
  "=" @anchor
  value: (_) @indent
  (#not-same-line? @anchor @indent))

(if_process
  "else" @anchor
  alternative: (_) @indent
  (#not-same-line? @anchor @indent))

(comment) @opaque
