; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Scopes

[
  (function_item)
  (function_signature_item)
  (for_expression)
  (if_expression)
  (match_arm)
  (while_expression)
  (struct_item)
  (enum_item)
  (type_item)
  (trait_item)
  (impl_item)
  (closure_expression)
  (block)
] @local.scope

; Definitions

(closure_parameters (identifier) @local.definition.variable.parameter)

(const_parameter
  name: (identifier) @local.definition.constant)

; A name that starts in capitals in a pattern is something to compare with, and defines nothing.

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

; References

(identifier) @local.reference
(type_identifier) @local.reference

; lifetimes / labels

; == scoped function calls and function defs ==
; avoid coloring functions as variables
(call_expression
  function: (scoped_identifier
    name: (identifier) @_))
(generic_function
  function: (scoped_identifier
    name: (identifier) @_))

; == other ==
(enum_variant (identifier) @_)

; What is called is a function, whatever holds it
(call_expression
  function: (identifier) @_)

(parameter
  pattern: (identifier) @local.definition.variable.parameter)

(type_parameters
  (type_identifier) @local.definition.type.parameter)

(let_declaration
  pattern: (identifier) @local.definition.variable)

(tuple_pattern
  (identifier) @local.definition.variable)

(tuple_enum_pattern
  (identifier) @local.definition.variable)

(for_expression
  pattern: (identifier) @local.definition.variable)
