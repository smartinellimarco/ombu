; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Scopes

[
  (abstract_class_declaration)
  (class_declaration)
  (conditional_type)
  (function_signature)
  (function_type)
  (interface_declaration)
  (index_signature)
  (method_signature)
  (type_alias_declaration)
] @local.scope

; Definitions

(type_parameter
  name: (type_identifier) @local.definition.type.parameter)

(infer_type
  (type_identifier) @local.definition.type.parameter)

(mapped_type_clause
  name: (type_identifier) @local.definition.type.parameter)

(required_parameter
  (identifier) @local.definition.variable.parameter)

(optional_parameter
  (identifier) @local.definition.variable.parameter)

; References

(type_identifier) @local.reference
