; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (attribute_payload)
  (class_binding)
  (class_function)
  (for_expression)
  (fun_expression)
  (functor)
  (let_binding)
  (let_expression)
  (match_case)
  (method_definition)
  (object_expression)
] @local.scope

(let_binding
  pattern: (value_name) @local.definition.variable
  (#set! local.scope "parent"))

(let_binding
  pattern: (value_name) @local.definition.function
  (parameter)
  (#set! local.scope "parent"))

(let_binding
  pattern: (value_name) @local.definition.function
  body: [
    (fun_expression)
    (function_expression)
  ]
  (#set! local.scope "parent"))

(value_pattern) @local.definition.variable

(parameter
  (value_pattern) @local.definition.variable.parameter)

(parameter
  (typed_pattern
    (value_pattern) @local.definition.variable.parameter))

(label_name) @local.definition.variable.parameter

(value_path
  .
  (value_name) @local.reference)

(application_expression
  function: (value_path
    (value_name) @_))
