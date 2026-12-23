; From nvim-treesitter (Apache-2.0).

[
  (assign)
  (block)
  (call_expression)
  (field_declaration_list)
  (function_declarator)
  (init_declarator)
  (init_expr)
  (macro_call)
  (return_statement)
  (state_block)
  (state_set)
] @indent

(statement
  ";") @indent

[
  ")"
  "]"
  "}"
] @outdent

(state_set
  "{" @outdent)

; An expression goes on below where it starts
[
  (binary_expression)
  (concatenated_string)
] @anchor @align

; Bodies without braces
((if_statement
  consequence: (statement
    (_) @_body) @indent) @anchor
  (#not-kind-eq? @_body "block"))

((else_statement
  consequence: (statement
    (_) @_body) @indent) @anchor
  (#not-kind-eq? @_body "block")
  (#not-kind-eq? @_body "if_statement"))

((for_statement
  body: (statement
    (_) @_body)) @indent
  (#not-kind-eq? @_body "block"))

((while_statement
  body: (statement
    (_) @_body)) @indent
  (#not-kind-eq? @_body "block"))

[
  "#define"
  "#elif"
  "#else"
  "#endif"
  "#if"
  "#ifdef"
  "#ifndef"
  "#include"
  (preproc_directive)
] @margin

; A macro of several lines
([
  (preproc_def
    value: (preproc_arg) @_value)
  (preproc_function_def
    value: (preproc_arg) @_value)
] @indent.always
  (#match? @_value "\\\\\r?\n"))

[
  (c_code)
  (comment)
  (string_literal)
] @opaque
