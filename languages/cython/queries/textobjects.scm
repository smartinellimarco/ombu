; inherits: python
((c_function_definition
  body: (block) @function.inside) @function.around
  (#not-has-parent? @function.around "cdef_statement"))

((cdef_statement
  (c_function_definition
    body: (block) @function.inside)) @function.around
  (#not-has-parent? @function.around "decorated_definition"))

(decorated_definition
  definition: (cdef_statement
    (c_function_definition
      body: (block) @function.inside))) @function.around

[
  (cppclass_definition
    body: (block)? @class.inside)
  (enum_definition
    body: (block)? @class.inside)
  (fused_definition
    body: (block)? @class.inside)
  (struct_definition
    body: (block)? @class.inside)
] @class.around

(c_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(enum_definition
  (block
    (enumerator) @entry.around))
