; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anonymous_function)
  (block)
  (case_clause)
  (function)
] @local.scope

(function_parameter
  name: (identifier) @local.definition.variable.parameter)

(let
  pattern: (identifier) @local.definition.variable)

(list_pattern
  (identifier) @local.definition.variable)

(tuple_pattern
  (identifier) @local.definition.variable)

(record_pattern_argument
  pattern: (identifier) @local.definition.variable)

(case_clause_pattern
  (identifier) @local.definition.variable)

(use_assignment
  (identifier) @local.definition.variable)

(identifier) @local.reference

(function_call
  function: (identifier) @_)
