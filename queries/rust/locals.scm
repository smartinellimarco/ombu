; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Scopes

[
  (function_item)
  (function_signature_item)
  (function_type)
  (for_expression)
  (if_expression)
  (match_arm)
  (while_expression)
  (struct_item)
  (enum_item)
  (union_item)
  (type_item)
  (trait_item)
  (impl_item)
  (closure_expression)
  (block)
] @local.scope

; Definitions

(function_item
  (parameters
    (parameter
      pattern: (identifier) @local.definition.variable.parameter)))

(closure_parameters (identifier) @local.definition.variable.parameter)

([
  (tuple_pattern (identifier) @local.definition.variable.parameter)
  (tuple_struct_pattern (identifier) @local.definition.variable.parameter)
  (reference_pattern (identifier) @local.definition.variable.parameter)
  (ref_pattern (identifier) @local.definition.variable.parameter)
]
  (#has-ancestor? @local.definition.variable.parameter "parameter" "closure_parameters"))

(type_parameter
  name: (type_identifier) @local.definition.type.parameter)

(const_parameter
  name: (identifier) @local.definition.constant)

; A name that starts in capitals in a pattern is something to compare with, and defines nothing.
([
  (captured_pattern . (identifier) @local.definition.variable)
  (field_pattern pattern: (identifier) @local.definition.variable)
  (for_expression pattern: (identifier) @local.definition.variable)
  (let_condition pattern: (identifier) @local.definition.variable)
  (let_declaration pattern: (identifier) @local.definition.variable)
  (match_pattern . (identifier) @local.definition.variable)
  (or_pattern (identifier) @local.definition.variable)
  (ref_pattern (identifier) @local.definition.variable)
  (reference_pattern (identifier) @local.definition.variable)
  (slice_pattern (identifier) @local.definition.variable)
  (tuple_pattern (identifier) @local.definition.variable)
  (tuple_struct_pattern (identifier) @local.definition.variable)
]
  (#match? @local.definition.variable "^[a-z_]")
  (#not-has-ancestor? @local.definition.variable "parameter" "closure_parameters"))

(field_pattern
  name: (shorthand_field_identifier) @local.definition.variable)

; Mutable variables

(let_declaration
  (mutable_specifier)
  pattern: (identifier) @local.definition.variable.mutable)
(mut_pattern
  (mutable_specifier)
  (identifier) @local.definition.variable.mutable)

(parameter
  (mutable_specifier)
  pattern: (identifier) @local.definition.variable.parameter.mutable)

((mut_pattern
  (identifier) @local.definition.variable.parameter.mutable)
  (#has-ancestor? @local.definition.variable.parameter.mutable "parameter" "closure_parameters"))

(self_parameter
  (mutable_specifier)
  (self) @local.definition.variable.builtin.mutable)

; References
(self) @local.reference
(identifier) @local.reference
(type_identifier) @local.reference

; lifetimes / labels
(lifetime (identifier) @_)
(label (identifier) @_)

; == scoped function calls and function defs ==
; avoid coloring functions as variables
(call_expression
  function: (scoped_identifier
    name: (identifier) @_))
(generic_function
  function: (scoped_identifier
    name: (identifier) @_))

(function_item
  name: (identifier) @_)
(function_signature_item
  name: (identifier) @_)

; == other ==
(enum_variant (identifier) @_)

; What is called is a function, whatever holds it
(call_expression
  function: (identifier) @_)
