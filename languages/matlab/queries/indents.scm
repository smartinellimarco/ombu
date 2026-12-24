; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments_statement)
  (assignment)
  (cell)
  (class_definition)
  (enumeration)
  (events)
  (for_statement)
  (function_definition)
  (if_statement)
  (matrix)
  (methods)
  (parenthesis)
  (properties)
  (spmd_statement)
  (switch_statement)
  (try_statement)
  (while_statement)
] @indent

[
  ")"
  "]"
  "catch"
  "else"
  "elseif"
  "end"
  "endfunction"
  "}"
] @outdent

(comment) @opaque

(function_call
  "(" @anchor) @indent

[
  (case_clause)
  (otherwise_clause)
] @indent @extend

; What is left open
(ERROR
  [
    "classdef"
    "enumeration"
    "events"
    "for"
    "function"
    "if"
    "methods"
    "parfor"
    "properties"
    "switch"
    "try"
    "while"
  ] @opener) @indent @extend

((ERROR)
  .
  (line_continuation) @indent @extend)

((ERROR
  (line_continuation))
  .
  (line_continuation) @extend.prevent-once)

((function_definition
  _ @_last .) @extend
  (#not-match? @_last "^end"))
