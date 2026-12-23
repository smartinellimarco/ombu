[
  (keyword_definition)
  (test_case_definition)
] @local.scope

((keyword_setting
  name: (_) @_name
  (arguments
    (argument
      .
      (scalar_variable
        (variable_name) @local.definition.variable.parameter))))
  (#match? @_name "^(?i)arguments$"))

(variable_name) @local.reference
