; inherits: c
; From Helix (MPL-2.0).

[
  (class_specifier)
  (for_range_loop)
  (lambda_expression)
  (namespace_definition)
  (template_declaration)
] @local.scope

(parameter_declaration
  declarator: (reference_declarator
    (identifier) @local.definition.variable.parameter))

(optional_parameter_declaration
  declarator: (identifier) @local.definition.variable.parameter)

(variadic_parameter_declaration
  declarator: (variadic_declarator
    (identifier) @local.definition.variable.parameter))

(variadic_parameter_declaration
  declarator: (_
    (variadic_declarator
      (identifier) @local.definition.variable.parameter)))

(parameter_declaration
  declarator: (array_declarator
    (parenthesized_declarator
      (reference_declarator
        (identifier) @local.definition.variable.parameter))))

(for_range_loop
  declarator: [
    (identifier) @local.definition.variable
    (reference_declarator
      (identifier) @local.definition.variable)
  ])

(structured_binding_declarator
  (identifier) @local.definition.variable)

(type_parameter_declaration
  (type_identifier) @local.definition.type.parameter)

(optional_type_parameter_declaration
  name: (type_identifier) @local.definition.type.parameter)

(variadic_type_parameter_declaration
  (type_identifier) @local.definition.type.parameter)

(type_identifier) @local.reference

(qualified_identifier
  name: (identifier) @_)

(template_function
  name: (identifier) @_)

(destructor_name
  (identifier) @_)

(function_declarator
  declarator: (identifier) @_)
