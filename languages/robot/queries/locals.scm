[
  (keyword_definition)
  (test_case_definition)
] @local.scope

((setting
  name: (setting_name) @_name
  (arguments
    (argument
      .
      (_
        (variable_name) @local.definition.variable.parameter))))
  (#match? @_name "^(?i)arguments$"))

(variable_name) @local.reference
