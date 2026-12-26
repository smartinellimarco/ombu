; inherits: _vim

[
  (block)
  (class_definition)
  (for_loop)
  (if_statement)
  (try_statement)
  (while_loop)
] @local.scope

(function_definition
  name: (identifier) @local.definition.function
  (#set! local.scope "parent"))

(class_definition
  name: (identifier) @local.definition.type
  (#set! local.scope "parent"))

(import_statement
  name: (identifier) @local.definition.namespace)

(parameter
  name: (identifier) @local.definition.variable.parameter)

(spread_parameter
  name: (identifier) @local.definition.variable.parameter)

(variable_declaration
  left: (identifier) @local.definition.variable)

(typed_variable
  name: (identifier) @local.definition.variable)

(variable_list
  (identifier) @local.definition.variable)
