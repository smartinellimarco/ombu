[
  (fun_expr)
  (let_expr)
  (match_branch)
] @local.scope

(let_binding
  pat: (pattern
    pat: (ident) @local.definition.variable))

(let_binding
  pat: (pattern
    pat: (ident) @local.definition.function)
  t1: (term
    (uni_term
      (fun_expr))))

(pattern_fun
  pat: (ident) @local.definition.variable.parameter)

(pattern_fun
  alias: (ident) @local.definition.variable.parameter)

(pattern_fun
  (record_pattern
    (field_pattern
      id: (ident) @local.definition.variable.parameter)))

(pattern_fun
  (record_pattern
    (last_field_pat
      (ident) @local.definition.variable.parameter)))

(atom
  (ident) @local.reference)
