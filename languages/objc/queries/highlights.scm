; inherits: _c
; From nvim-treesitter (Apache-2.0).

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_cmd" "self" "super"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "Nil" "nil"))

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "NO" "YES"))

; Types

[
  "BOOL"
  "Class"
  "IMP"
  "SEL"
  "id"
] @type.builtin

((type_identifier) @type.builtin
  (#eq? @type.builtin "instancetype"))

(class_declaration
  (identifier) @type)

(class_interface
  .
  "@interface"
  .
  (identifier) @type)

(class_interface
  superclass: (identifier) @type)

(class_interface
  category: (identifier) @namespace)

(class_implementation
  .
  "@implementation"
  .
  (identifier) @type)

(class_implementation
  superclass: (identifier) @type)

(class_implementation
  category: (identifier) @namespace)

(protocol_declaration
  .
  "@protocol"
  .
  (identifier) @type)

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

(struct_declarator
  (identifier) @variable.other.member)

(struct_declarator
  (_
    declarator: (identifier) @variable.other.member))

(property_implementation
  (identifier) @variable.other.member)

; Methods: `store:didLoad:` is one name

(method_definition
  (identifier) @function.method)

(method_declaration
  (identifier) @function.method)

(message_expression
  method: (identifier) @function.method)

(selector_expression) @function.method

(property_attribute
  (identifier) @keyword.storage.modifier)

(property_attribute
  (identifier) @_which
  "="
  (identifier) @function.method
  (#any-of? @_which "getter" "setter"))

; Parameters

(method_parameter
  (identifier) @variable.parameter)

(parameter_declaration
  declarator: (function_declarator
    declarator: (parenthesized_declarator
      (block_pointer_declarator
        declarator: (identifier) @variable.parameter))))

; The preprocessor

[
  "@import"
  "#import"
] @keyword.control.import

(module_import
  (identifier) @namespace)

(preproc_undef) @keyword.directive

(preproc_undef
  name: (identifier) @constant)

; Attributes

(availability_attribute_specifier) @attribute

[
  "availability"
  "objc_bridge_related"
] @attribute

[
  (platform)
  (version_number)
] @constant

(available_expression
  (identifier) @constant)

; Keywords

[
  "@compatibility_alias"
  "@end"
  "@implementation"
  "@interface"
  "@property"
  "@protocol"
] @keyword.storage.type

(class_declaration
  [
    "@"
    "class"
  ] @keyword.storage.type)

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
  "@defs"
  "@encode"
  "@selector"
  "__builtin_available"
  "__imag"
  "__real"
  "__typeof"
  "__typeof__"
  "typeof"
] @keyword.operator

"va_arg" @function.builtin

[
  "@autoreleasepool"
  "@synchronized"
] @keyword.control

"in" @keyword.control.repeat

[
  "@catch"
  "@finally"
  "@throw"
  "@try"
  "__catch"
  "__finally"
  "__try"
] @keyword.control.exception

; Signs

"^" @operator

"@" @punctuation.special

(protocol_reference_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(parameterized_arguments
  [
    "<"
    ">"
  ] @punctuation.bracket)

(generic_specifier
  [
    "<"
    ">"
  ] @punctuation.bracket)

(enum_specifier
  [
    "CF_CLOSED_ENUM"
    "CF_ENUM"
    "CF_OPTIONS"
    "NS_CLOSED_ENUM"
    "NS_ENUM"
    "NS_ERROR_ENUM"
    "NS_OPTIONS"
  ] @function.macro)
