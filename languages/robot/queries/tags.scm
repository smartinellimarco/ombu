(keyword_definition
  name: (name) @name) @definition.function

(test_case_definition
  name: (name) @name) @definition.method

(variable_definition
  name: (_
    (variable_name) @name)) @definition.variable
