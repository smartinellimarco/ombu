; From nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (block)
  (catch_statement)
  (for_statement)
  (foreach_statement)
  (function_declaration)
  (lambda_expression)
  (member_declaration)
] @local.scope

(parameter
  .
  (identifier) @local.definition.variable.parameter)

(local_declaration
  [
    ","
    "local"
  ]
  .
  (identifier) @local.definition.variable)

((local_declaration
  (function_declaration
    (identifier) @local.definition.function))
  (#set! local.scope "parent"))

(foreach_statement
  index: (identifier) @local.definition.variable)

(foreach_statement
  value: (identifier) @local.definition.variable)

(catch_statement
  (identifier) @local.definition.variable)

(const_declaration
  "const"
  .
  (identifier) @local.definition.constant)

(identifier) @local.reference

(deref_expression
  "."
  .
  (identifier) @_)

(global_variable
  (identifier) @_)

(table_slot
  (identifier) @_
  .
  "=")

(member_declaration
  (identifier) @_
  .
  "=")

(attribute_declaration
  left: (identifier) @_)

(call_expression
  function: (identifier) @_)
