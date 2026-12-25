; inherits: python
[
  (abstract_function_declarator)
  (base_classes)
  (c_parameters)
  (object_specification)
  (parenthesized_declarator)
  (sizeof_expression)
  (template_parameters)
  (tuple_type)
  (type_index)
] @indent

; A body goes a level from where what it is of starts, and what is below it can be of it
([
  (ELIF_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (ELSE_clause
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (IF_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (c_function_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (cdef_statement
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (cppclass_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (enum_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (extern_block
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (fused_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (property_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
  (struct_definition
    [
      ":"
      (ERROR)
      (block)
    ] @indent)
] @anchor @extend)

; The comments before a body are out of it
([
  (ELIF_clause
    ":"
    .
    (comment)+ @indent)
  (ELSE_clause
    ":"
    .
    (comment)+ @indent)
  (IF_statement
    ":"
    .
    (comment)+ @indent)
  (c_function_definition
    ":"
    .
    (comment)+ @indent)
  (cdef_statement
    ":"
    .
    (comment)+ @indent)
  (cppclass_definition
    ":"
    .
    (comment)+ @indent)
  (enum_definition
    ":"
    .
    (comment)+ @indent)
  (extern_block
    ":"
    .
    (comment)+ @indent)
  (fused_definition
    ":"
    .
    (comment)+ @indent)
  (property_definition
    ":"
    .
    (comment)+ @indent)
  (struct_definition
    ":"
    .
    (comment)+ @indent)
] @anchor)

; They go where the body does until they are written
(IF_statement
  "IF" @anchor
  [
    (ELIF_clause
      "ELIF" @indent @outdent)
    (ELSE_clause
      "ELSE" @indent @outdent)
  ])

; What follows the first one on the line of the bracket goes below it
([
  (c_parameters
    .
    (_) @anchor)
  (template_parameters
    .
    (_) @anchor)
  (type_index
    .
    (_) @anchor)
] @align
  (#same-line? @align @anchor))

; What is left open
(ERROR
  [
    "cdef"
    "cpdef"
  ] @opener
  ":" @indent @extend .)
