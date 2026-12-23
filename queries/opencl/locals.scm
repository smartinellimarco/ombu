; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (compound_statement)
  (for_statement)
  (function_definition)
  (preproc_function_def)
] @local.scope

; The parameters of what is only declared are of nobody else
((function_declarator) @local.scope
  (#not-has-parent? @local.scope "function_definition" "pointer_declarator"))

((pointer_declarator
  (function_declarator) @local.scope) @_pointer
  (#not-has-parent? @_pointer "function_definition" "pointer_declarator"))

; A constructor has the name of its class, which is a type
((function_declarator
  declarator: (identifier) @local.definition.function)
  (#not-has-ancestor? @local.definition.function "field_declaration_list")
  (#set! local.scope "parent"))

(parameter_declaration
  declarator: (identifier) @local.definition.variable.parameter)

(parameter_declaration
  declarator: (_
    declarator: (identifier) @local.definition.variable.parameter))

(parameter_declaration
  declarator: (_
    declarator: (_
    declarator: (identifier) @local.definition.variable.parameter)))

(parameter_declaration
  declarator: (_
    declarator: (_
    declarator: (_
    declarator: (identifier) @local.definition.variable.parameter))))

(parameter_declaration
  declarator: (_
    declarator: (_
    declarator: (_
    declarator: (_
    declarator: (identifier) @local.definition.variable.parameter)))))

(parameter_declaration
  declarator: (function_declarator
    declarator: (parenthesized_declarator
      (_
        declarator: (identifier) @local.definition.variable.parameter))))

(preproc_params
  (identifier) @local.definition.variable.parameter)

(enumerator
  name: (identifier) @local.definition.type.enum.variant)

((declaration
  declarator: [
    (identifier) @local.definition.variable
    (init_declarator
      declarator: (identifier) @local.definition.variable)
    (array_declarator
      declarator: (identifier) @local.definition.variable)
    (pointer_declarator
      declarator: (identifier) @local.definition.variable)
    (init_declarator
      declarator: (_
        declarator: (identifier) @local.definition.variable))
  ])
  (#not-match? @local.definition.variable "^[A-Z][A-Z\\d_]*$"))

(type_definition
  declarator: (type_identifier) @local.definition.type)

(identifier) @local.reference

(call_expression
  function: (identifier) @_)

(attribute
  (identifier) @_)

(attribute_specifier
  (argument_list
    (identifier) @_))
