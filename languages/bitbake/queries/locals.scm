; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

;; Scopes

[
  (list_comprehension)
  (set_comprehension)
  (dictionary_comprehension)
  (generator_expression)
  (python_function_definition)
  (lambda)
] @local.scope

;; Definitions

; Parameters
(parameters
  (python_identifier) @local.definition.variable.parameter)
(parameters
  (typed_parameter
    (python_identifier) @local.definition.variable.parameter))
(parameters
  (default_parameter
    name: (python_identifier) @local.definition.variable.parameter))
(parameters
  (typed_default_parameter
    name: (python_identifier) @local.definition.variable.parameter))
(parameters
  (list_splat_pattern ; *args
    (python_identifier) @local.definition.variable.parameter))
(parameters
  (dictionary_splat_pattern ; **kwargs
    (python_identifier) @local.definition.variable.parameter))
(parameters
  (python_identifier) @local.definition.variable.builtin
  (#any-of? @local.definition.variable.builtin "self" "cls")) ; label self/cls as builtin

(lambda_parameters
  (python_identifier) @local.definition.variable.parameter)

; Imports
(import_statement
  name: (dotted_name
    (python_identifier) @local.definition.namespace))

(import_statement
  name: (aliased_import
    alias: (python_identifier) @local.definition.namespace))

(type_parameter
  (type
    (python_identifier) @local.definition.type.parameter))

(for_in_clause
  left: (python_identifier) @local.definition.variable)

(for_in_clause
  left: (_
    (python_identifier) @local.definition.variable))

;; References

(python_identifier) @local.reference

; don't make the name of kwargs locals
(keyword_argument
  name: (python_identifier) @_)

(attribute
  attribute: (python_identifier) @_)

; What is called is a function, whatever holds it
(call
  function: (python_identifier) @_)
