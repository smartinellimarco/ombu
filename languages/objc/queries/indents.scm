; inherits: c

[
  (array_literal)
  (dictionary_literal)
  (instance_variables)
  (method_parameter)
  (property_attributes_declaration)
] @indent

; What is inside of a class is at its level
(instance_variables
  (instance_variable
    (visibility_specification) @outdent))

; Each part of a call goes on under the one that starts it
((message_expression
  receiver: (_)
  .
  method: (identifier) @anchor) @align
  (#same-line? @align @anchor))

[
  "@catch"
  "@finally"
] @extend.prevent-once
