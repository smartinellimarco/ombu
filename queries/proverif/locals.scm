[
  (decl_process_macro)
  (decl_query)
  (eqlist)
  (function_macro_def)
  (process)
] @local.scope

(typedecl
  (ident) @local.definition.variable.parameter)

(process_new
  .
  (ident) @local.definition.variable)

(process_let
  (pattern
    (ident) @local.definition.variable))

(process_input
  (pattern
    (ident) @local.definition.variable))

(process_get
  (pattern
    (ident) @local.definition.variable))

(source_file
  (decl
    [
      (decl_const
        (ident) @local.definition.constant)
      (decl_free
        (ident) @local.definition.constant)
    ]))

(ident) @local.reference

[
  (gterm_function_call
    name: (ident) @_)
  (process_function_call
    name: (ident) @_)
  (pterm_function_call
    name: (ident) @_)
  (term_function_call
    name: (ident) @_)
  (typeid
    (ident) @_)
]
