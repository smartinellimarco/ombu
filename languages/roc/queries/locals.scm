; From nvim-treesitter (Apache-2.0).

[
  (anon_fun_expr)
  (body_expression)
  (for_expr)
  (match_branch)
  (nominal_methods)
] @local.scope

((identifier_pattern
  (identifier) @local.definition.variable)
  (#not-has-ancestor? @local.definition.variable "argument_patterns"))

((identifier_pattern
  (identifier) @local.definition.variable.parameter)
  (#has-ancestor? @local.definition.variable.parameter "argument_patterns"))

([
  (record_field_pattern
    .
    (field_name) @local.definition.variable
    .)
  (record_field_pattern
    (field_name) @local.definition.variable
    .
    (default_value))
]
  (#not-has-ancestor? @local.definition.variable "argument_patterns"))

([
  (record_field_pattern
    .
    (field_name) @local.definition.variable.parameter
    .)
  (record_field_pattern
    (field_name) @local.definition.variable.parameter
    .
    (default_value))
]
  (#has-ancestor? @local.definition.variable.parameter "argument_patterns"))

((spread_pattern
  (identifier) @local.definition.variable)
  (#not-has-ancestor? @local.definition.variable "argument_patterns"))

((spread_pattern
  (identifier) @local.definition.variable.parameter)
  (#has-ancestor? @local.definition.variable.parameter "argument_patterns"))

((as_pattern
  (identifier) @local.definition.variable)
  (#not-has-ancestor? @local.definition.variable "argument_patterns"))

((as_pattern
  (identifier) @local.definition.variable.parameter)
  (#has-ancestor? @local.definition.variable.parameter "argument_patterns"))

(var_declaration
  name: (identifier) @local.definition.variable)

(import_file_expr
  (identifier) @local.definition.variable)

(identifier) @local.reference

(record_field_expr
  .
  (field_name) @local.reference
  .)

(annotation_pre_colon
  (identifier) @_)

(field_access_expr
  (identifier) @_)

(function_call_pnc_expr
  caller: (variable_expr
    (identifier) @_))

(static_dispatch_target
  (identifier) @_)

(tag
  (identifier) @_)

(variable_expr
  (module)
  (identifier) @_)
