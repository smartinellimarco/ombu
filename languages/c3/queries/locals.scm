[
  (compound_stmt)
  (for_stmt)
  (foreach_stmt)
  (func_definition)
  (lambda_expr)
  (macro_declaration)
] @local.scope

(param
  name: (_) @local.definition.variable.parameter)

(declaration
  name: (ident) @local.definition.variable)

(foreach_var
  (ident) @local.definition.variable)

(ident_expr
  .
  [
    (ct_ident)
    (hash_ident)
    (ident)
  ] @local.reference)

(call_expr
  function: (ident_expr
    (ident) @_))
