[
  (alt)
  (exp_lambda)
  (exp_let_in)
  (function)
] @local.scope

(function
  name: (variable) @local.definition.function
  patterns: (_)
  (#set! local.scope "parent"))

(patterns
  (pat_name
    (variable) @local.definition.variable.parameter))

(pat_name
  (variable) @local.definition.variable)

(exp_name
  (variable) @local.reference)

(exp_apply
  .
  (exp_name
    (variable) @_))
