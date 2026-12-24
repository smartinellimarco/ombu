[
  (compound_stmt)
  (fun_call_expr)
  (fun_call_stmt)
  (formatted_string)
  (function_body)
  (machine_body)
  (named_tuple_expr)
  (named_tuple_type)
  (primitive_module_expr)
  (unnamed_tuple_expr)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(block_comment) @opaque

; Their brace can be in a line of its own
(enum_type_def_decl
  "{" @anchor) @indent

(invariant_group_decl
  "{" @anchor) @indent

(proof_block_decl
  "{" @anchor) @indent

(receive_stmt
  "{" @anchor) @indent

(state_decl
  "{" @anchor) @indent

; The parameters of a function
(foreign_fun_decl
  "(" @anchor
  (fun_param_list) @indent)

(p_fun_decl
  "(" @anchor
  (fun_param_list) @indent)

; A body of one statement, without braces
(if_stmt
  then_branch: (statement) @indent
  (#not-match? @indent "^\\{")) @anchor

(if_stmt
  else_branch: (statement) @indent
  (#not-match? @indent "^(\\{|if\\b)")) @anchor

(while_stmt
  (statement) @indent
  (#not-match? @indent "^\\{")) @anchor

(foreach_stmt
  (statement) @indent
  (#not-match? @indent "^\\{")) @anchor

; What goes on in the next line
[
  (announce_stmt)
  (assert_stmt)
  (assign_stmt)
  (assume_stmt)
  (axiom_decl)
  (invariant_decl)
  (named_module_decl)
  (print_stmt)
  (pure_decl)
  (raise_stmt)
  (refinement_test_decl)
  (return_stmt)
  (safety_test_decl)
  (send_stmt)
] @indent

; What is left open
(ERROR
  [
    "foreach"
    "if"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "->"
    ":"
    "="
    "else"
  ] @indent @extend)

(ERROR
  "assert"
  "," @indent @extend)
