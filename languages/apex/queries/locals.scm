; inherits: _soql
; From nvim-treesitter (Apache-2.0).

([
  (class_declaration)
  (interface_declaration)
] @local.scope
  (#set! local.scope-inherits false))

[
  (block)
  (catch_clause)
  (constructor_declaration)
  (enhanced_for_statement)
  (for_statement)
  (method_declaration)
  (switch_rule)
] @local.scope

(formal_parameter
  name: (identifier) @local.definition.variable.parameter)

(local_variable_declaration
  declarator: (variable_declarator
    name: (identifier) @local.definition.variable))

(enhanced_for_statement
  name: (identifier) @local.definition.variable)

(when_sobject_type
  (identifier) @local.definition.variable)

(field_declaration
  declarator: (variable_declarator
    name: (identifier) @local.definition.variable.other.member))

((field_declaration
  declarator: (variable_declarator
    name: (identifier) @local.definition.constant))
  (#match? @local.definition.constant "^_*[A-Z][A-Z0-9_]+$"))

(type_parameter
  (type_identifier) @local.definition.type.parameter)

[
  (identifier)
  (type_identifier)
] @local.reference

(method_invocation
  name: (identifier) @_)

(field_access
  field: (identifier) @_)

(annotation
  name: (identifier) @_)

(annotation_key_value
  key: (identifier) @_)

(object_creation_expression
  arguments: (argument_list
    (assignment_expression
      left: (identifier) @_)))
