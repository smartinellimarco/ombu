; inherits: tsrx

(component_expression) @local.scope

(reactive_object
  (shorthand_property_identifier) @local.reference)

(component_expression
  name: (identifier) @_)

(member_expression
  property: (unbox_expression
    (identifier) @_))

[
  (jsx_element_name
    (unbox_expression
      (identifier) @_))
  (jsx_member_name
    (unbox_expression
      (identifier) @_))
  (jsx_non_namespaced_element_name
    (unbox_expression
      (identifier) @_))
]
