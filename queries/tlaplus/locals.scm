; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (bounded_quantification)
  (choose)
  (function_definition)
  (function_literal)
  (lambda)
  (let_in)
  (module)
  (module_definition)
  (non_terminal_proof)
  (operator_definition)
  (pcal_algorithm)
  (pcal_macro)
  (pcal_procedure)
  (pcal_process)
  (pcal_with)
  (set_filter)
  (set_map)
  (theorem)
  (unbounded_quantification)
] @local.scope

(constant_declaration
  (identifier) @local.definition.constant)

(constant_declaration
  (operator_declaration
    name: (identifier) @local.definition.constant))

(variable_declaration
  (identifier) @local.definition.variable.other.member)

((operator_definition
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

((function_definition
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

((module_definition
  name: (identifier) @local.definition.namespace)
  (#set! local.scope "parent"))

((theorem
  name: (identifier) @local.definition.constant)
  (#set! local.scope "parent"))

(assumption
  name: (identifier) @local.definition.constant)

[
  (choose
    (identifier) @local.definition.variable.parameter)
  (lambda
    (identifier) @local.definition.variable.parameter)
  (module_definition
    parameter: (identifier) @local.definition.variable.parameter)
  (new
    (identifier) @local.definition.variable.parameter)
  (operator_definition
    parameter: (identifier) @local.definition.variable.parameter)
  (pcal_macro_decl
    parameter: (identifier) @local.definition.variable.parameter)
  (pcal_proc_decl
    (pcal_proc_var_decl
      (identifier) @local.definition.variable.parameter))
  (pcal_with
    (identifier) @local.definition.variable.parameter)
  (pick_proof_step
    (identifier) @local.definition.variable.parameter)
  (quantifier_bound
    (identifier) @local.definition.variable.parameter)
  (quantifier_bound
    (tuple_of_identifiers
      (identifier) @local.definition.variable.parameter))
  (take_proof_step
    (identifier) @local.definition.variable.parameter)
  (unbounded_quantification
    (identifier) @local.definition.variable.parameter)
]

[
  (choose
    (tuple_of_identifiers
      (identifier) @local.definition.variable.parameter))
  (module_definition
    parameter: (operator_declaration
      name: (identifier) @local.definition.variable.parameter))
  (operator_definition
    parameter: (operator_declaration
      name: (identifier) @local.definition.variable.parameter))
]

(pcal_var_decl
  (identifier) @local.definition.variable.other.member)

(pcal_proc_var_decls
  (pcal_proc_var_decl
    (identifier) @local.definition.variable))

(identifier_ref) @local.reference

[
  (except_update_record_field
    (identifier_ref) @_)
  (record_value
    (_)
    (identifier_ref) @_)
  (substitution
    (identifier_ref) @_
    (gets))
]
