; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Scopes

[
  (function_declaration)
  (method_declaration)
  (func_literal)
  (type_declaration)
  (block)
  (for_statement)
  (if_statement)
  (expression_switch_statement)
  (type_switch_statement)
  (communication_case)
] @local.scope

; Definitions

(parameter_declaration (identifier) @local.definition.variable.parameter)
(variadic_parameter_declaration (identifier) @local.definition.variable.parameter)

(const_declaration
 (const_spec
  name: (identifier) @local.definition.constant))

(type_parameter_declaration
  name: (identifier) @local.definition.type.parameter)

(receive_statement
  left: (expression_list
    (identifier) @local.definition.variable))

(var_spec
 name: (identifier) @local.definition.variable)

(short_var_declaration
 left: (expression_list (identifier) @local.definition.variable))

(range_clause
 left: (expression_list (identifier) @local.definition.variable))

; Bound identifier of `switch v := x.(type)`.
(type_switch_statement
 alias: (expression_list (identifier) @local.definition.variable))

; References

(identifier) @local.reference

; Field names in struct literals are identifier rather than field_identifier,
; these cannot be locals.
(keyed_element . (literal_element (identifier) @_))

(type_identifier) @local.reference

; What is called is a function, whatever holds it
(call_expression
  function: (identifier) @_)
