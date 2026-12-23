; From nvim-treesitter (Apache-2.0).

[
  (block)
  (for_statement)
  (funcdef)
  (preproc_function_def)
  (state_block)
  (state_set)
] @local.scope

(funcdef
  (declarator
    (function_declarator
      declarator: (identifier) @local.definition.function))
  (#set! local.scope "parent"))

(funcdef
  (declarator
    (pointer_declarator
      (function_declarator
        declarator: (identifier) @local.definition.function)))
  (#set! local.scope "parent"))

(init_declarator
  (declarator
    (identifier) @local.definition.variable))

(init_declarator
  (declarator
    (array_declarator
      .
      (identifier) @local.definition.variable)))

(init_declarator
  (declarator
    (pointer_declarator
      (identifier) @local.definition.variable)))

(param_decl
  (declarator
    (identifier) @local.definition.variable.parameter))

(param_decl
  (declarator
    (_
      (identifier) @local.definition.variable.parameter)))

(preproc_params
  (identifier) @local.definition.variable.parameter)

(identifier) @local.reference

(basetype
  (identifier) @_)

(call_expression
  function: (identifier) @_)

(field_expression
  field: (identifier) @_)

(macro_call
  function: (identifier) @_)

(member_decl
  (declarator
    (identifier) @_))

(parameter_expansion
  (identifier) @_)

(state
  name: (identifier) @_)

(state_set
  name: (identifier) @_)

(state_statement
  name: (identifier) @_)

(transition
  name: (identifier) @_)
