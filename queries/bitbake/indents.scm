; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (list)
  (tuple)
  (dictionary)
  (set)

  (if_statement)
  (for_statement)
  (while_statement)
  (with_statement)
  (try_statement)
  (import_from_statement)

  (parenthesized_expression)
  (generator_expression)
  (list_comprehension)
  (set_comprehension)
  (dictionary_comprehension)

  (tuple_pattern)
  (list_pattern)
  (argument_list)
  (parameters)

  (python_function_definition)
] @indent

; Workaround for the tree-sitter grammar creating large errors when a
; try_statement is missing the except/finally clause
(ERROR
  "try"
  .
  ":" @indent @extend)
(ERROR
  .
  "def") @indent @extend
(ERROR
  (block) @indent @extend
  )

[
  (if_statement)
  (for_statement)
  (while_statement)
  (with_statement)
  (try_statement)

  (python_function_definition)

  (except_clause)
  (finally_clause)
] @extend

[
  (return_statement)
  (break_statement)
  (continue_statement)
  (raise_statement)
  (pass_statement)
] @extend.prevent-once

[
  ")"
  "]"
  "}"
] @outdent
(elif_clause
  "elif" @outdent)
(else_clause
  "else" @outdent)
(except_clause
  "except" @outdent)
(finally_clause
  "finally" @outdent)

; What follows the first one on the line of the bracket goes below it
([
  (argument_list
    .
    (_) @anchor)
  (dictionary
    .
    (_) @anchor)
  (list
    .
    (_) @anchor)
  (parameters
    .
    (_) @anchor)
  (parenthesized_expression
    .
    (_) @anchor)
  (set
    .
    (_) @anchor)
  (tuple
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

; Lines joined with a backslash. Inside a bracket, the bracket says.
([
  (binary_operator)
  (boolean_operator)
  (comparison_operator)
] @indent
  (#not-has-ancestor? @indent
    "argument_list" "dictionary" "list" "parenthesized_expression" "set" "subscript" "tuple"))

(assignment
  right: (concatenated_string)) @indent

(return_statement
  (concatenated_string)) @indent

(lambda) @indent

; String bodies (triple-quoted strings span lines) are literal content.
(python_string) @opaque

; Tasks, and values that go on in more lines
[
  (anonymous_python_function)
  (function_definition)
  (string)
] @indent

(string
  "\"" @outdent
  .)
