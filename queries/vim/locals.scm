; From nvim-treesitter (Apache-2.0).

[
  (function_definition)
  (lambda_expression)
] @local.scope

(function_declaration
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

(parameters
  (identifier) @local.definition.variable.parameter)

(default_parameter
  name: (identifier) @local.definition.variable.parameter)

(lambda_expression
  (identifier) @local.definition.variable.parameter
  .
  [
    ","
    "->"
  ])

(let_statement
  left: (identifier) @local.definition.variable)

(for_loop
  variable: (identifier) @local.definition.variable)

(identifier) @local.reference

; `g:a` is another one than `a`
(scoped_identifier
  (identifier) @_)

(field_expression
  field: (identifier) @_)

(call_expression
  function: (identifier) @_)
