; From Helix (MPL-2.0).

[
  (anon_event_handler)
  (foreign_fun_decl)
  (p_fun_decl)
  (pure_decl)
  (quant_expr)
  (recv_case)
] @local.scope

(fun_param
  name: (identifier) @local.definition.variable.parameter)

[
  (primitive_expr
    (identifier) @local.reference)
  (var_lvalue
    name: (identifier) @local.reference)
]
