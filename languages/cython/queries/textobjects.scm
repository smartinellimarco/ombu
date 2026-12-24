; inherits: python
(cdef_statement
  (cvar_def
    (c_function_definition
      (block) @function.inside))) @function.around

[
  (cppclass)
  (enum)
  (fused)
  (struct)
] @class.around

(struct
  (struct_suite) @class.inside)

(enum
  (enum_block) @class.inside)

(c_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
