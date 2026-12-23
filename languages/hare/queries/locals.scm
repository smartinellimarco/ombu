; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (block)
  (case)
  (for_statement)
  (function_declaration)
] @local.scope

(parameter
  .
  (identifier) @local.definition.variable.parameter)

[
  (const_declaration
    "const"
    .
    (identifier) @local.definition.variable)
  (let_declaration
    "let"
    .
    (identifier) @local.definition.variable)
  (let_expression
    .
    "let"
    .
    (identifier) @local.definition.variable)
]

(identifier) @local.reference

[
  (field
    .
    (identifier) @_)
  (field_assignment
    .
    (identifier) @_)
  (member_expression
    "."
    (identifier) @_)
  (scoped_type_identifier
    (identifier) @_)
  (struct_literal
    .
    (identifier) @_)
  (enum_field
    .
    (identifier) @_)
]
