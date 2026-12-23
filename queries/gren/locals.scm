[
  (anonymous_function_expr)
  (when_is_branch)
  (let_in_expr)
  (value_declaration)
] @local.scope

(value_declaration
  functionDeclarationLeft: (function_declaration_left
    .
    (lower_case_identifier) @local.definition.function
    pattern: (_))
  (#set! local.scope "parent"))

(let_in_expr
  valueDeclaration: (value_declaration
    functionDeclarationLeft: (function_declaration_left
      .
      (lower_case_identifier) @local.definition.variable
      .))
  (#set! local.scope "parent"))

(function_declaration_left
  (lower_pattern
    (lower_case_identifier) @local.definition.variable.parameter))

(function_declaration_left
  (record_pattern
    (record_pattern_field
      name: (lower_case_identifier) @local.definition.variable.parameter)))

(anonymous_function_expr
  param: (pattern
    (lower_pattern
      (lower_case_identifier) @local.definition.variable.parameter)))

(when_is_branch
  pattern: (pattern
    (union_pattern
      (lower_pattern
        (lower_case_identifier) @local.definition.variable))))

(value_expr
  name: (value_qid
    .
    (lower_case_identifier) @local.reference))

(function_call_expr
  target: (value_expr
    name: (value_qid
      .
      (lower_case_identifier) @_)))
