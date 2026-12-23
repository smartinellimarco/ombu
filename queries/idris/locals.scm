; From nvim-treesitter (Apache-2.0).

[
  (alt)
  (exp_lambda)
  (exp_let_in)
  (function)
] @local.scope

(function
  (lhs
    (funvar
      subject: (loname) @local.definition.function
      patterns: (_)))
  (#set! local.scope "parent"))

(pat_name
  (loname) @local.definition.variable)

(patterns
  (pat_name
    (loname) @local.definition.variable.parameter))

(lambda_args
  (pat_name
    (loname) @local.definition.variable.parameter))

(exp_name
  (loname) @local.reference)
