; What Objective-C adds to C or to C++. From nvim-treesitter (Apache-2.0).

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_cmd" "self" "super"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Nil" "nil"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "NO" "YES"))

; Types
((type_identifier) @type.builtin
  (#any-of? @type.builtin "BOOL" "Class" "IMP" "SEL" "id" "instancetype"))

(class_declaration
  (identifier) @type)

(class_interface
  name: (identifier) @type)

(class_interface
  superclass: (identifier) @type)

(class_interface
  category: (identifier) @namespace)

(class_implementation
  name: (identifier) @type)

(class_implementation
  superclass: (identifier) @type)

(class_implementation
  category: (identifier) @namespace)

(protocol_declaration
  name: (identifier) @type)

(protocol_expression
  name: (identifier) @type)

(protocol_forward_declaration
  (identifier) @type)

(protocol_reference_list
  (identifier) @type)

(compatibility_alias_declaration
  (identifier) @type)

((message_expression
  receiver: (identifier) @type)
  (#match? @type "^[A-Z]+[a-z]"))

; Members
(property_implementation
  (identifier) @variable.other.member)

; Methods: `store:didLoad:` is one name
(method_definition
  (identifier) @function.method)

(method_declaration
  (identifier) @function.method)

(message_expression
  method: (identifier) @function.method)

(selector_expression
  name: (_) @function.method)

(method_identifier
  [
    ":"
    (identifier)
  ] @function.method)

(property_attribute
  name: (identifier) @keyword.storage.modifier)

(property_attribute
  value: (_) @function.method)

; Parameters
(method_parameter
  name: (identifier) @variable.parameter)

(parameter_declaration
  declarator: (function_declarator
    declarator: (parenthesized_declarator
      (block_pointer_declarator
        declarator: (identifier) @variable.parameter))))

; The preprocessor
[
  "#import"
  "@import"
] @keyword.control.import

(module_import
  (identifier) @namespace)

(available_expression
  (identifier) @constant)

; Keywords
[
  "@class"
  "@compatibility_alias"
  "@end"
  "@implementation"
  "@interface"
  "@property"
  "@protocol"
] @keyword.storage.type

[
  "@dynamic"
  "@optional"
  "@required"
  "@synthesize"
  "__contravariant"
  "__covariant"
  (protocol_qualifier)
  (visibility_specification)
] @keyword.storage.modifier

(property_implementation
  "class" @keyword.storage.modifier)

(method_definition
  [
    "+"
    "-"
  ] @keyword.function)

(method_declaration
  [
    "+"
    "-"
  ] @keyword.function)

[
  "@available"
  "@encode"
  "@selector"
  "__builtin_available"
] @keyword.operator

(protocol_expression
  "@protocol" @keyword.operator)

[
  "@autoreleasepool"
  "@synchronized"
] @keyword.control

(for_statement
  "in" @keyword.control.repeat)

[
  "@catch"
  "@finally"
  "@throw"
  "@try"
] @keyword.control.exception

; Signs
(block_literal
  "^" @operator)

"@" @punctuation.special

(protocol_reference_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(type_parameters
  [
    "<"
    ">"
  ] @punctuation.bracket)
