[
  (arguments)
  (array)
  (class_declaration)
  (compile_if)
  (enum_declaration)
  (for_each_statement)
  (for_statement)
  (function_declaration)
  (function_expression)
  (if_statement)
  (interface_declaration)
  (namespace_declaration)
  (object)
  (parameters)
  (parenthesized_expression)
  (try_statement)
  (while_statement)
] @indent

[
  ")"
  "]"
  "end class"
  "end enum"
  "end for"
  "end function"
  "end if"
  "end interface"
  "end namespace"
  "end sub"
  "end try"
  "end while"
  "next"
  "}"
  "#end if"
  (catch_clause)
  (compile_else)
  (compile_else_if)
  (else_clause)
  (else_if_clause)
] @outdent

; What is left open
(ERROR
  [
    "#if"
    "for"
    "function"
    "if"
    "sub"
    "try"
    "while"
  ] @opener) @indent @extend

(ERROR
  "for each" @opener) @indent @extend

(ERROR
  [
    "#else"
    "else"
  ] @outdent)

(template_string) @opaque
