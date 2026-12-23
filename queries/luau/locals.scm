; From Helix (MPL-2.0).

[
  (anon_fn)
  (block)
  (fn_stmt)
  (for_in_stmt)
  (for_range_stmt)
  (local_fn_stmt)
  (repeat_stmt)
  (type_fn_stmt)
  (type_stmt)
] @local.scope

(param
  parameter_name: (name) @local.definition.variable.parameter)

((param
  parameter_name: (name) @local.definition.variable.builtin)
  (#eq? @local.definition.variable.builtin "self"))

(binding
  variable_name: (name) @local.definition.variable)

(local_var_stmt
  (bindinglist
    .
    (binding
      variable_name: (name) @local.definition.function)
    .)
  (explist
    .
    (anon_fn)
    .))

((local_fn_stmt
  function_name: (name) @local.definition.function)
  (#set! local.scope "parent"))

[
  (generic
    (name) @local.definition.type.parameter)
  (_
    generic_type_name: (name) @local.definition.type.parameter)
]

(var
  [
    variable_name: (name) @local.reference
    table_name: (name) @local.reference
  ])

(namedtype
  type_name: (name) @local.reference)

; A constant stays one where it is used, and what is called is a function
((name) @_constant
  (#match? @_constant "^_*[A-Z][A-Z0-9_]+$"))

(call_stmt
  invoked: (var
    variable_name: (name) @_))
