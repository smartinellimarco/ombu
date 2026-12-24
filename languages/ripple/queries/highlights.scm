; inherits: tsrx

(component_expression
  name: (identifier) @constructor)

; `@count` reads what a tracked value holds
(unbox_expression
  "@" @operator)

(subscript_expression
  "@" @operator)

(member_expression
  property: (unbox_expression
    (identifier) @variable.other.member))

(call_expression
  function: (member_expression
    property: (unbox_expression
      (identifier) @function.method)))

[
  (jsx_element_name
    (unbox_expression
      (identifier) @constructor))
  (jsx_member_name
    (unbox_expression
      (identifier) @constructor))
  (jsx_non_namespaced_element_name
    (unbox_expression
      (identifier) @constructor))
]

(reactive_object
  (shorthand_property_identifier) @variable)

[
  "#["
  "#{"
] @punctuation.bracket

(jsx_expression
  directive: _ @keyword.directive)

; <tsx:react>
(jsx_element_name
  (jsx_namespace_name
    (identifier) @tag))

(variable_declarator
  name: (identifier) @constructor
  (initializer
    (component_expression)))

(pair
  key: (property_name
    (identifier) @constructor)
  value: (component_expression))
