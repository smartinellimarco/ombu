[
  (environment)
  (function_definition)
  (iteration)
  (lambda)
  (letrec_environment)
  (rule)
  (with_environment)
] @local.scope

(function_definition
  (arguments
    (identifier) @local.definition.variable.parameter))

(rule
  (arguments
    (identifier) @local.definition.variable.parameter))

(parameters
  (identifier) @local.definition.variable.parameter)

(iteration
  current_iter: (identifier) @local.definition.variable.parameter)

((function_definition
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(identifier) @local.reference

(access
  definition: (identifier) @_)
