; inherits: python
; From Helix (MPL-2.0).

[
  (IF_statement)
  (c_function_definition)
  (c_parameters)
  (cdef_definition_block)
  (cppclass)
  (enum)
  (extern_block)
  (fused)
  (property_definition)
  (struct)
] @indent

[
  (IF_statement)
  (c_function_definition)
  (cdef_definition_block)
  (cppclass)
  (enum)
  (extern_block)
  (fused)
  (property_definition)
  (struct)
] @extend

[
  (ELIF_clause
    "ELIF" @outdent)
  (ELSE_clause
    "ELSE" @outdent)
]

; What is left open
(ERROR
  [
    "cdef"
    "cpdef"
  ] @opener
  ":" @indent @extend .)
