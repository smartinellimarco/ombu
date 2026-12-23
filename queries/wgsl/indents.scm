; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (argument_list_expression)
  (attribute)
  (case_compound_statement)
  (continuing_compound_statement)
  (loop_statement)
  (parenthesized_expression)
  (switch_statement)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(block_comment) @opaque

((compound_statement) @indent
  (#not-has-parent? @indent "function_declaration"))

(function_declaration
  "(" @anchor) @indent

(struct_declaration
  "{" @anchor) @indent

(ERROR
  "fn"
  (identifier)
  "(" @anchor) @indent

((variable_statement
  "=" @_sign
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))
