(fn_definition) @local.scope

(param
  (identifier) @local.definition.variable.parameter)

(fn_definition
  (body_item
    (variable_declaration
      (non_fn_definition
        .
        (identifier) @local.definition.variable))))

(identifier) @local.reference

[
  (annotation
    (identifier) @_)
  (fn_call
    callee: (identifier) @_)
  (labeledArg
    label: (identifier) @_)
  (member_expr
    property: (identifier) @_)
  (type_name
    (identifier) @_)
]
