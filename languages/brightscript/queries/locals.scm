[
  (function_declaration)
  (function_expression)
] @local.scope

(parameter
  name: (identifier) @local.definition.variable.parameter)

(assignment
  left: (identifier) @local.definition.variable)

(for_statement
  variable: (identifier) @local.definition.variable)

(for_each_statement
  variable: (identifier) @local.definition.variable)

(catch_clause
  variable: (identifier) @local.definition.variable)

(const_declaration
  name: (identifier) @local.definition.constant)

(class_declaration
  name: (identifier) @local.definition.type)

(enum_declaration
  name: (identifier) @local.definition.type)

((function_declaration
  name: (identifier) @local.definition.function)
  (#set! local.scope "parent"))

(identifier) @local.reference

(member_expression
  member: (identifier) @_)

(attribute_expression
  attribute: (identifier) @_)

(callfunc_expression
  function: (identifier) @_)

(field
  name: (identifier) @_)

(class_body
  (function_declaration
    name: (identifier) @_))

(method_signature
  name: (identifier) @_)

(enum_member
  name: (identifier) @_)

(label
  name: (identifier) @_)

(goto_statement
  label: (identifier) @_)

(pair
  key: (identifier) @_)

(path
  (identifier) @_)

((identifier) @_m
  (#match? @_m "^(?i:m|super)$"))
