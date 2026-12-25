; inherits: _semicolon
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (ambiguous_function_call_expression)
  (anonymous_array_expression)
  (array_element_expression)
  (assignment_expression)
  (block)
  (coderef_call_expression)
  (conditional_expression)
  (function_call_expression)
  (hash_element_expression)
  (method_call_expression)
  (quoted_word_list)
  (signature)
  (variable_declaration)
] @indent

[
  (data_section)
  (heredoc_content)
  (pod)
] @opaque

; What has no `;` yet goes on below
(expression_statement) @indent @extend

(ERROR
  [
    "and"
    "or"
  ] @indent @extend .)
