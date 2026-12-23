(keyword_definition
  (name) @name) @definition.function

(test_case_definition
  (name) @name) @definition.method

(variable_definition
  [
    (dictionary_variable
      (variable_name) @name)
    (list_variable
      (variable_name) @name)
    (scalar_variable
      (variable_name) @name)
  ]) @definition.variable
