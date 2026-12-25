; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list)
  (assignment)
  (compound_statement)
  (comprehension_expression)
  (curly_expression)
  (do_clause)
  (for_statement)
  (function_definition)
  (if_statement)
  (let_statement)
  (macro_definition)
  (matrix_expression)
  (parenthesized_expression)
  (quote_statement)
  (return_statement)
  (struct_definition)
  (try_statement)
  (tuple_expression)
  (vector_expression)
  (while_statement)
] @indent

; f(a,
;   b)
((argument_list
  .
  (_) @anchor) @align
  (#same-line? @align @anchor))

((curly_expression
  .
  (_) @anchor) @align
  (#same-line? @align @anchor))

[
  ")"
  "]"
  "catch"
  "else"
  "elseif"
  "finally"
  "}"
] @outdent

; What is in a module stays at the margin, and so does its `end`
[
  (compound_statement
    "end" @outdent)
  (do_clause
    "end" @outdent)
  (for_statement
    "end" @outdent)
  (function_definition
    "end" @outdent)
  (if_statement
    "end" @outdent)
  (let_statement
    "end" @outdent)
  (macro_definition
    "end" @outdent)
  (quote_statement
    "end" @outdent)
  (struct_definition
    "end" @outdent)
  (try_statement
    "end" @outdent)
  (while_statement
    "end" @outdent)
]

; What is left open
(ERROR
  [
    "begin"
    "do"
    "for"
    "function"
    "if"
    "let"
    "macro"
    "quote"
    "struct"
    "try"
    "while"
  ] @opener) @indent @extend

(ERROR
  (operator) @indent @extend)

(ERROR
  [
    "("
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

; The bracket of a call has no node of its own until the call has something
((ERROR
  (_) @opener .) @indent @extend
  (#match? @extend "[(\\[{]\\s*$"))

((ERROR
  "(" @_before
  .
  (_) @anchor) @align @extend
  (#match? @extend ",\\s*$"))

[
  (block_comment)
  (command_literal)
  (string_literal)
] @opaque
