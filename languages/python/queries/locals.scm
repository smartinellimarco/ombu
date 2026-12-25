; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

;; Scopes

[
  (list_comprehension)
  (set_comprehension)
  (dictionary_comprehension)
  (generator_expression)
  (class_definition)
  (type_alias_statement)
  (function_definition)
  (lambda)
] @local.scope

;; Definitions

; Parameters
(parameters
  (identifier) @local.definition.variable.parameter)
(parameters
  (typed_parameter
    (identifier) @local.definition.variable.parameter))
(parameters
  (default_parameter
    name: (identifier) @local.definition.variable.parameter))
(parameters
  (typed_default_parameter
    name: (identifier) @local.definition.variable.parameter))
(parameters
  (list_splat_pattern ; *args
    (identifier) @local.definition.variable.parameter))
(parameters
  (dictionary_splat_pattern ; **kwargs
    (identifier) @local.definition.variable.parameter))
(parameters
  (identifier) @local.definition.variable.builtin
  (#any-of? @local.definition.variable.builtin "self" "cls")) ; label self/cls as builtin

(lambda_parameters
  (identifier) @local.definition.variable.parameter)

; Imports
(import_statement
  name: (dotted_name
    (identifier) @local.definition.namespace))

(import_statement
  name: (aliased_import
    alias: (identifier) @local.definition.namespace))

; In `list[T]` the brackets only use it
((type_parameter
  [
    (type
      [
        (identifier) @local.definition.type.parameter
        (constrained_type
          .
          (type
            (identifier) @local.definition.type.parameter))
        (splat_type
          (identifier) @local.definition.type.parameter)
      ])
    (_
      name: (type
        [
          (identifier) @local.definition.type.parameter
          (constrained_type
            .
            (type
              (identifier) @local.definition.type.parameter))
          (splat_type
            (identifier) @local.definition.type.parameter)
        ]))
  ]) @_parameters
  (#has-parent? @_parameters "class_definition" "function_definition"))

(type_alias_statement
  left: (type
    (generic_type
      (type_parameter
        [
          (type
            [
              (identifier) @local.definition.type.parameter
              (constrained_type
                .
                (type
                  (identifier) @local.definition.type.parameter))
              (splat_type
                (identifier) @local.definition.type.parameter)
            ])
          (_
            name: (type
              [
                (identifier) @local.definition.type.parameter
                (constrained_type
                  .
                  (type
                    (identifier) @local.definition.type.parameter))
                (splat_type
                  (identifier) @local.definition.type.parameter)
              ]))
        ]))))

(for_in_clause
  left: (identifier) @local.definition.variable)

(for_in_clause
  left: (_
    (identifier) @local.definition.variable))

;; References

(identifier) @local.reference

; don't make the name of kwargs locals
(keyword_argument
  name: (identifier) @_)

(attribute
  attribute: (identifier) @_)

; What is called is a function, whatever holds it
(call
  function: (identifier) @_)
