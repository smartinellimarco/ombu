; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; A method doesn't see the variables around it, and a block does
([
  (class)
  (method)
  (module)
  (singleton_class)
  (singleton_method)
] @local.scope
  (#set! local.scope-inherits false))

[
  (block)
  (do_block)
  (lambda)
] @local.scope

(method_parameters
  (identifier) @local.definition.variable.parameter)

(lambda_parameters
  (identifier) @local.definition.variable.parameter)

(block_parameters
  (identifier) @local.definition.variable.parameter)

(destructured_parameter
  (identifier) @local.definition.variable.parameter)

(block_parameter
  name: (identifier) @local.definition.variable.parameter)

(hash_splat_parameter
  name: (identifier) @local.definition.variable.parameter)

(keyword_parameter
  name: (identifier) @local.definition.variable.parameter)

(optional_parameter
  name: (identifier) @local.definition.variable.parameter)

(splat_parameter
  name: (identifier) @local.definition.variable.parameter)

(assignment
  left: (identifier) @local.definition.variable)

(operator_assignment
  left: (identifier) @local.definition.variable)

(left_assignment_list
  (identifier) @local.definition.variable)

(destructured_left_assignment
  (identifier) @local.definition.variable)

(rest_assignment
  (identifier) @local.definition.variable)

(for
  pattern: (identifier) @local.definition.variable)

(exception_variable
  (identifier) @local.definition.variable)

(as_pattern
  name: (identifier) @local.definition.variable)

(keyword_pattern
  value: (identifier) @local.definition.variable)

(in_clause
  pattern: (identifier) @local.definition.variable)

(array_pattern
  (identifier) @local.definition.variable)

(find_pattern
  (identifier) @local.definition.variable)

(alternative_pattern
  (identifier) @local.definition.variable)

(identifier) @local.reference

(call
  receiver: (_)
  method: (identifier) @_)

(call
  method: (identifier) @_
  arguments: (_))
