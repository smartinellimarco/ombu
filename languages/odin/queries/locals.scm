; From nvim-treesitter (Apache-2.0).

[
  (block)
  (for_statement)
  (asm_procedure)
  (procedure)
  (switch_case)
] @local.scope

(parameter
  (identifier) @local.definition.variable.parameter)

(default_parameter
  .
  (identifier) @local.definition.variable.parameter)

(procedure
  (type
    (tuple_type
      (named_type
        .
        (identifier) @local.definition.variable.parameter))))

(identifier) @local.reference

(member_expression
  (_)
  .
  "."
  .
  (identifier) @_)

(struct_field
  .
  (identifier) @_)

(call_expression
  function: (identifier) @_)

(attribute
  (identifier) @_)
